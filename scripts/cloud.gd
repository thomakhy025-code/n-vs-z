extends Node
## Website accounts. Guest play stays in the local progress file.
## Google sign-in stores that same progress under the player's account.
## A signed-in invasion plan is uploaded to invasions/{uid} for other accounts to search.
## Desktop builds never call the JavaScript bridge.

signal account_changed
signal save_arrived(data: Dictionary)
signal profile_arrived(data: Dictionary)
signal board_arrived(rows: Array)
signal invasions_arrived(rows: Array)

const API_KEY := "AIzaSyCyiYPfJ2oS2Dx4UTXzKVmbLgDVUUyHZYk"
const AUTH_DOMAIN := "n-vs-z-saves.firebaseapp.com"
const PROJECT_ID := "n-vs-z-saves"
const APP_ID := "1:594180242834:web:2c03ff1f34f96a4062554b"
const GOOGLE_CLIENT_ID := "594180242834-t0016tou7ua2ds2huboi4alj79lu6irf.apps.googleusercontent.com"

var signed_in: bool = false
var display_name: String = ""
var email: String = ""
var last_error: String = ""
var hold_push: bool = true
var profile_ready: bool = false

var _status: String = "boot"
var _uid: String = ""
var _last_save: String = ""
var _last_push: String = ""
var _last_profile: String = ""
var _last_board: String = ""
var _last_profile_push: String = ""
var _last_invasion_push: String = ""
var _wait: float = 0.0

const BOOT := """
(function(){
  if (window.__acct) return;
  window.__acct = {status:'boot', uid:'', name:'', email:'', error:'', saveJson:'', profileJson:'', boardJson:'', invasionJson:'', gen:0, started:false, want:false, cfg:null, auth:null, db:null, pendingToken:'', wantBoard:false, wantSignIn:false, wantSwitch:false, boardTimer:0, boardBusy:false};
  function keepLetters(raw) {
    var out = '';
    var text = String(raw || '');
    for (var i = 0; i < text.length; i++) {
      var c = text.charAt(i);
      var ok = (c >= '0' && c <= '9') || (c >= 'A' && c <= 'Z') || (c >= 'a' && c <= 'z');
      if (ok && out.length < 16) out += c;
    }
    return out;
  }
  function clean(s) { return String(s || '').split('<<NV>>').join(' '); }
  function payloadOf(jwt) {
    try {
      var part = jwt.split('.')[1].split('-').join('+').split('_').join('/');
      while (part.length % 4) part += '=';
      return JSON.parse(atob(part));
    } catch (e) { return null; }
  }
  function takeHash() {
    var hash = window.location.hash || '';
    if (hash.indexOf('id_token=') < 0) return;
    var params = new URLSearchParams(hash.substring(1));
    var idToken = params.get('id_token') || '';
    var next = window.location.pathname + window.location.search;
    history.replaceState(null, '', next);
    if (!idToken) return;
    var body = payloadOf(idToken);
    var nonce = '';
    try { nonce = sessionStorage.getItem('nvsz_nonce') || ''; } catch (e2) {}
    try { sessionStorage.removeItem('nvsz_nonce'); } catch (e3) {}
    if (!body || (nonce && body.nonce && body.nonce !== nonce)) {
      window.__acct.error = 'Google sign-in did not finish.';
      return;
    }
    window.__acct.pendingToken = idToken;
  }
  takeHash();
  window.nvAcctState = function() {
    var a = window.__acct;
    var save = a.saveJson || '';
    var profile = a.profileJson || '';
    var board = a.boardJson || '';
    var invasion = a.invasionJson || '';
    a.saveJson = '';
    a.profileJson = '';
    a.boardJson = '';
    a.invasionJson = '';
    return [a.gen, a.status, clean(a.uid), clean(a.name), clean(a.email), clean(a.error), save, profile, board, invasion].join('<<NV>>');
  };
  function loadScript(src, next, fail) {
    var tag = document.createElement('script');
    tag.src = src;
    tag.onload = next;
    tag.onerror = fail;
    document.head.appendChild(tag);
  }
  var srcs = [
    'https://www.gstatic.com/firebasejs/10.14.1/firebase-app-compat.js',
    'https://www.gstatic.com/firebasejs/10.14.1/firebase-auth-compat.js',
    'https://www.gstatic.com/firebasejs/10.14.1/firebase-firestore-compat.js'
  ];
  function loadAt(i) {
    if (i >= srcs.length) { window.nvAcctTry(); return; }
    loadScript(srcs[i], function(){ loadAt(i + 1); }, function(){
      window.__acct.status = 'error';
      window.__acct.error = 'Could not reach Google.';
    });
  }
  function ios() {
    var ua = navigator.userAgent || '';
    if (ua.indexOf('iPad') >= 0 || ua.indexOf('iPhone') >= 0 || ua.indexOf('iPod') >= 0) return true;
    return navigator.platform === 'MacIntel' && navigator.maxTouchPoints > 1;
  }
  window.nvAcctStart = function(cfg) {
    window.__acct.cfg = cfg;
    window.__acct.want = true;
    if (typeof firebase !== 'undefined' && firebase.firestore) window.nvAcctTry();
    else loadAt(0);
  };
  function pullProfile(a, user) {
    var uid = user.uid;
    a.db.collection('profiles').doc(uid).get().then(function(doc) {
      if (a.uid !== uid) return;
      var data = doc.exists ? doc.data() : {};
      if (data && data.updated) delete data.updated;
      a.profileJson = JSON.stringify(data || {});
      a.gen += 1;
    }).catch(function() {
      if (a.uid !== uid) return;
      a.error = 'Could not load the profile.';
      a.profileJson = '{}';
      a.gen += 1;
    });
  }
  function pullSave(a, user) {
    var uid = user.uid;
    a.db.collection('saves').doc(uid).get().then(function(doc) {
      if (a.uid !== uid) return;
      var data = doc.exists ? doc.data() : {};
      if (data && data.updated) delete data.updated;
      a.saveJson = JSON.stringify(data || {});
      a.gen += 1;
    }).catch(function() {
      if (a.uid !== uid) return;
      a.error = 'Could not load the saved game.';
      a.gen += 1;
    });
  }
  function applyUser(a, user, fresh) {
    a.status = 'signed';
    a.uid = user.uid;
    a.name = user.displayName || user.email || 'Google';
    a.email = user.email || '';
    a.error = '';
    if (fresh) {
      a.saveJson = '';
      a.profileJson = '';
      a.gen += 1;
      pullSave(a, user);
      pullProfile(a, user);
    }
  }
  window.nvAcctTry = function() {
    var a = window.__acct;
    if (!a.want || a.started) return;
    if (typeof firebase === 'undefined' || !firebase.auth || !firebase.firestore) return;
    a.started = true;
    try {
      firebase.initializeApp(a.cfg);
      a.auth = firebase.auth();
      a.db = firebase.firestore();
      a.auth.setPersistence(firebase.auth.Auth.Persistence.LOCAL).catch(function(){});
      if (a.pendingToken) {
        var token = a.pendingToken;
        a.pendingToken = '';
        var cred = firebase.auth.GoogleAuthProvider.credential(token);
        a.auth.signInWithCredential(cred).catch(function() {
          a.error = 'Google sign-in did not finish.';
        });
      }
      a.auth.getRedirectResult().catch(function() {
        if (!a.error) a.error = 'Google sign-in did not finish.';
      });
      a.auth.onAuthStateChanged(function(user) {
        if (user) {
          var fresh = a.uid !== user.uid;
          applyUser(a, user, fresh);
        } else {
          a.status = 'guest';
          a.uid = '';
          a.name = '';
          a.email = '';
          a.saveJson = '';
          a.profileJson = '';
          a.gen += 1;
          if (a.error === 'Still connecting. Try again in a moment.') a.error = '';
        }
        if (a.wantBoard) fetchBoard(a);
        if (a.wantSignIn) {
          var switching = !!a.wantSwitch;
          a.wantSignIn = false;
          a.wantSwitch = false;
          if (switching || !user) window.nvAcctSignIn(switching);
        }
      });
    } catch (e) {
      a.status = 'error';
      a.error = 'Google sign-in is not ready.';
    }
  };
  function startRedirect() {
    var a = window.__acct;
    var clientId = a.cfg && a.cfg.clientId ? a.cfg.clientId : '';
    if (!clientId) {
      a.error = 'Google sign-in is not ready.';
      return;
    }
    var nonce = Math.random().toString(36).slice(2) + Date.now().toString(36);
    try { sessionStorage.setItem('nvsz_nonce', nonce); } catch (e4) {}
    var back = location.origin + location.pathname;
    var url = 'https://accounts.google.com/o/oauth2/v2/auth?client_id=' + encodeURIComponent(clientId)
      + '&redirect_uri=' + encodeURIComponent(back)
      + '&response_type=id_token'
      + '&scope=' + encodeURIComponent('openid email profile')
      + '&nonce=' + encodeURIComponent(nonce)
      + '&prompt=select_account'
      + '&state=nvsz';
    location.assign(url);
  }
  function forceChooser(a) {
    var provider = new firebase.auth.GoogleAuthProvider();
    provider.setCustomParameters({prompt: 'select_account'});
    a.auth.signInWithRedirect(provider).catch(function() { startRedirect(); });
  }
  function reloadAccount(a, user) {
    if (a.error === 'Choose a Google account.') a.error = '';
    pullSave(a, user);
    pullProfile(a, user);
  }
  window.nvAcctSignIn = function(switching) {
    var a = window.__acct;
    if (!a.auth) {
      a.wantSignIn = true;
      a.wantSwitch = !!switching;
      return;
    }
    a.wantSignIn = false;
    a.wantSwitch = false;
    var from = a.uid || '';
    if (switching && from) a.error = 'Choose a Google account.';
    var provider = new firebase.auth.GoogleAuthProvider();
    provider.setCustomParameters({prompt: 'select_account'});
    var started = Date.now();
    a.auth.signInWithPopup(provider).then(function(result) {
      var user = result && result.user;
      if (!user) return;
      var same = from !== '' && user.uid === from;
      if (switching && same && Date.now() - started < 900) {
        forceChooser(a);
        return;
      }
      if (same) reloadAccount(a, user);
    }).catch(function(err) {
      var code = err && err.code ? err.code : '';
      if (code === 'auth/popup-closed-by-user' || code === 'auth/cancelled-popup-request') {
        if (a.error === 'Choose a Google account.') a.error = '';
        return;
      }
      if (switching && from) forceChooser(a);
      else startRedirect();
    });
  };
  window.nvAcctSignOut = function() {
    var a = window.__acct;
    if (!a.auth) return;
    a.auth.signOut().then(function(){ a.error = ''; }).catch(function() {
      a.error = 'Could not sign out.';
    });
  };
  function whole(n) {
    var v = Math.round(Number(n) || 0);
    if (v < 0) v = 0;
    return v;
  }
  window.nvAcctPush = function(data) {
    var a = window.__acct;
    if (!a.auth || !a.auth.currentUser || !a.db || !data) return '0';
    var body = {
      unlocked: whole(data.unlocked),
      cleared: whole(data.cleared),
      diamonds: whole(data.diamonds),
      saber_skin: !!data.saber_skin,
      saber_worn: String(data.saber_worn || 'none'),
      sheet_owned: String(data.sheet_owned || ''),
      sheet_worn: String(data.sheet_worn || ''),
      diamond_paid: whole(data.diamond_paid),
      code_paid: !!data.code_paid,
      coins: whole(data.coins),
      upgrades: String(data.upgrades || ''),
      story_version: whole(data.story_version),
      story_seen: String(data.story_seen || ''),
      skill_marks: String(data.skill_marks || ''),
      level_pay: String(data.level_pay || ''),
      intros: String(data.intros || ''),
      duel_celebrated: !!data.duel_celebrated,
      invasion_waves: String(data.invasion_waves || ''),
      invasion_gems: String(data.invasion_gems || ''),
      invasion_skills: String(data.invasion_skills || ''),
      auto_left: whole(data.auto_left),
      auto_at: Math.min(4000000000, Math.max(0, Math.round(Number(data.auto_at) || 0))),
      early: String(data.early || ''),
      weapons: String(data.weapons || ''),
      worn: String(data.worn || ''),
      absorber: String(data.absorber || ''),
      legend: whole(data.legend),
      pity: String(data.pity || ''),
      roads: String(data.roads || ''),
      last_pull: String(data.last_pull || ''),
      updated: firebase.firestore.FieldValue.serverTimestamp()
    };
    var saveUid = a.auth.currentUser.uid;
    a.db.collection('saves').doc(saveUid).set(body, {merge: true}).then(function() {
      if (a.error === 'Could not save to Google.') a.error = '';
      a.gen += 1;
    }).catch(function() {
      a.error = 'Could not save to Google.';
    });
    return '1';
  };
  function seconds(n) {
    var v = Number(n) || 0;
    if (v < 0) v = 0;
    if (v > 86400) v = 86400;
    return Math.round(v * 10) / 10;
  }
  window.nvAcctPushProfile = function(data) {
    var a = window.__acct;
    if (!a.auth || !a.auth.currentUser || !a.db || !data) return '0';
    var name = keepLetters(data.name);
    if (name.length < 2) return '0';
    var known = {sword:1, archer:1, shield:1, saber:1, lancer:1, berserker:1, horse:1, suicide:1, assassin:1, heal:1, level:1};
    var fav = String(data.favorite || '');
    if (!known[fav]) fav = '';
    var skin = String(data.favorite_skin || '');
    if (skin !== 'sheet') skin = '';
    var saber = 'none';
    var body = {
      name: name,
      cleared: Math.min(70, whole(data.cleared)),
      story_version: whole(data.story_version),
      clear_time: seconds(data.clear_time),
      favorite: fav,
      favorite_skin: skin,
      hero_sheet: !!data.hero_sheet,
      saber_worn: saber,
      best_rank: Math.min(100000, whole(data.best_rank)),
      updated: firebase.firestore.FieldValue.serverTimestamp()
    };
    var profileUid = a.auth.currentUser.uid;
    a.db.collection('profiles').doc(profileUid).set(body, {merge: true}).catch(function() {
      a.error = 'Could not save the profile.';
    });
    return '1';
  };
  window.nvAcctShiftInvasion = function(uid, delta, base) {
    var a = window.__acct;
    if (!a.db || !a.auth || !a.auth.currentUser) return;
    if (delta !== 50 && delta !== -50) return;
    var id = String(uid || '');
    if (!id) return;
    var ref = a.db.collection('profiles').doc(id);
    function once(left) {
      a.db.runTransaction(function(tx) {
        return tx.get(ref).then(function(doc) {
          if (!doc.exists) return 'missing';
          var d = doc.data() || {};
          var own = a.auth.currentUser.uid === id;
          var cur = 1000;
          if (typeof d.invasion_score === 'number') cur = Math.round(d.invasion_score);
          else if (own) cur = Math.round(Number(base));
          if (cur < 0) cur = 0;
          if (cur > 1000000) cur = 1000000;
          var next = cur + delta;
          if (next < 0) next = 0;
          if (next > 1000000) next = 1000000;
          if (next === cur) return 'ok';
          tx.update(ref, {
            invasion_score: next,
            updated: firebase.firestore.FieldValue.serverTimestamp()
          });
          return 'ok';
        });
      }).then(function(state) {
        if (state === 'missing' && left > 0) setTimeout(function() { once(left - 1); }, 500);
      }).catch(function() {});
    }
    once(6);
  };
  function planTextOk(text) {
    if (!text || text.length > 927) return false;
    return /^[A-Za-z0-9,;|~]+$/.test(text);
  }
  window.nvAcctPushInvasion = function(plan) {
    var a = window.__acct;
    if (!a.auth || !a.auth.currentUser || !a.db) return '0';
    var text = String(plan || '');
    if (!planTextOk(text)) return '0';
    var invasionUid = a.auth.currentUser.uid;
    a.db.collection('invasions').doc(invasionUid).set({
      plan: text,
      updated: firebase.firestore.FieldValue.serverTimestamp()
    }).catch(function() {
      a.error = 'Could not save the invasion.';
    });
    return '1';
  };
  window.nvAcctSearchInvasions = function() {
    var a = window.__acct;
    function publish(rows) {
      a.invasionJson = JSON.stringify(rows || []);
      a.gen += 1;
    }
    if (!a.db || !a.auth || !a.auth.currentUser) {
      publish([]);
      return;
    }
    var mine = a.auth.currentUser.uid;
    function namesOf(ps) {
      var names = {};
      if (!ps) return names;
      ps.forEach(function(doc) {
        var d = doc.data() || {};
        names[doc.id] = keepLetters(d.name);
      });
      return names;
    }
    var people = new Promise(function(resolve) {
      var settled = false;
      var timer = setTimeout(function() {
        if (settled) return;
        settled = true;
        resolve(null);
      }, 8000);
      a.db.collection('profiles').get().then(function(ps) {
        if (settled) return;
        settled = true;
        clearTimeout(timer);
        resolve(ps);
      }).catch(function() {
        if (settled) return;
        settled = true;
        clearTimeout(timer);
        resolve(null);
      });
    });
    a.db.collection('invasions').get().then(function(snap) {
      return people.then(function(ps) {
        var names = namesOf(ps);
        var rows = [];
        snap.forEach(function(doc) {
          if (doc.id === mine) return;
          var d = doc.data() || {};
          var plan = String(d.plan || '');
          if (!planTextOk(plan)) return;
          rows.push({uid: doc.id, plan: plan, name: names[doc.id] || ''});
        });
        publish(rows);
      });
    }).catch(function() {
      publish([]);
    });
  };
  function clearBoardNote(a) {
    if (a.error === 'Could not load the ranking.' || a.error === 'Sign in with Google to see the ranking.' || a.error === 'Could not reach Google.' || a.error === 'Still connecting. Try again in a moment.') {
      a.error = '';
    }
  }
  function fetchBoard(a) {
    if (!a.db || a.boardBusy) return;
    a.wantBoard = false;
    a.boardBusy = true;
    if (a.boardTimer) {
      clearTimeout(a.boardTimer);
      a.boardTimer = 0;
    }
    a.boardGen = (a.boardGen || 0) + 1;
    var gen = a.boardGen;
    var timer = setTimeout(function() {
      if (a.boardGen !== gen || !a.boardBusy) return;
      a.boardBusy = false;
      a.error = 'Could not load the ranking.';
    }, 20000);
    a.db.collection('profiles').get().then(function(snap) {
      if (a.boardGen !== gen) return;
      clearTimeout(timer);
      a.boardBusy = false;
      var rows = [];
      snap.forEach(function(doc) {
        var d = doc.data() || {};
        rows.push({
          uid: doc.id,
          name: keepLetters(d.name),
          cleared: Math.min(70, whole(d.cleared)),
          clear_time: seconds(d.clear_time),
          favorite: String(d.favorite || ''),
          favorite_skin: String(d.favorite_skin || ''),
          hero_sheet: !!d.hero_sheet,
          saber_worn: String(d.saber_worn || 'none'),
          best_rank: Math.min(100000, whole(d.best_rank)),
          invasion_played: typeof d.invasion_score === 'number' && isFinite(d.invasion_score),
          invasion_score: (typeof d.invasion_score === 'number' && isFinite(d.invasion_score)) ? Math.max(0, Math.min(1000000, Math.round(d.invasion_score))) : 0
        });
      });
      clearBoardNote(a);
      a.boardJson = JSON.stringify(rows);
      a.gen += 1;
    }).catch(function(err) {
      if (a.boardGen !== gen) return;
      clearTimeout(timer);
      a.boardBusy = false;
      var code = err && err.code ? String(err.code) : '';
      if (code === 'permission-denied' && (!a.auth || !a.auth.currentUser)) {
        a.wantBoard = true;
        a.error = 'Sign in with Google to see the ranking.';
      } else {
        a.error = 'Could not load the ranking.';
      }
    });
  }
  window.nvAcctLoadBoard = function() {
    var a = window.__acct;
    a.wantBoard = true;
    if (!a.db || (a.status !== 'guest' && a.status !== 'signed')) {
      if (a.status === 'error' && !a.db) return;
      if (!a.boardTimer) {
        a.boardTimer = setTimeout(function() {
          a.boardTimer = 0;
          if (!a.wantBoard || a.boardBusy || a.error) return;
          if (!a.db) a.error = 'Could not reach Google.';
          else a.error = 'Google sign-in is not ready.';
        }, 20000);
      }
      return;
    }
    fetchBoard(a);
  };
})();
"""


func configured() -> bool:
	return API_KEY != "" and AUTH_DOMAIN != "" and PROJECT_ID != "" and APP_ID != "" and GOOGLE_CLIENT_ID != ""


func _ready() -> void:
	if not OS.has_feature("web"):
		set_process(false)
		return
	if not configured():
		set_process(false)
		return
	JavaScriptBridge.eval(BOOT, true)
	var cfg := JSON.stringify({
		"apiKey": API_KEY,
		"authDomain": AUTH_DOMAIN,
		"projectId": PROJECT_ID,
		"appId": APP_ID,
		"clientId": GOOGLE_CLIENT_ID,
	})
	JavaScriptBridge.eval("nvAcctStart(" + cfg + ")", true)


func _process(delta: float) -> void:
	if not OS.has_feature("web"):
		return
	_wait -= delta
	if _wait > 0.0:
		return
	_wait = 0.25
	_poll()


func sign_in(switching: bool = false) -> void:
	if not OS.has_feature("web"):
		return
	if not configured():
		last_error = "Google sign-in is not connected yet."
		account_changed.emit()
		return
	JavaScriptBridge.eval("nvAcctSignIn(" + ("true" if switching else "false") + ")", true)
	if switching:
		last_error = "Choose a Google account."
		account_changed.emit()


func sign_out() -> void:
	if not OS.has_feature("web") or not configured():
		return
	JavaScriptBridge.eval("nvAcctSignOut()", true)


func uid() -> String:
	return _uid


func push(data: Dictionary) -> void:
	if not OS.has_feature("web") or not configured() or not signed_in or hold_push:
		return
	var json := JSON.stringify(data)
	if json == _last_push:
		return
	_last_push = json
	JavaScriptBridge.eval("nvAcctPush(" + json + ")", true)


func shift_invasion(uid: String, delta: int, base: int) -> void:
	if not OS.has_feature("web") or not configured() or not signed_in:
		return
	if uid == "" or (delta != 50 and delta != -50):
		return
	var grounded := clampi(base, 0, 1000000)
	JavaScriptBridge.eval("nvAcctShiftInvasion(" + JSON.stringify(uid) + "," + str(delta) + "," + str(grounded) + ")", true)


func push_profile(data: Dictionary) -> void:
	if not OS.has_feature("web") or not configured() or not signed_in or not profile_ready or hold_push:
		return
	var json := JSON.stringify(data)
	if json == _last_profile_push:
		return
	_last_profile_push = json
	JavaScriptBridge.eval("nvAcctPushProfile(" + json + ")", true)


func load_board() -> void:
	if not OS.has_feature("web") or not configured():
		return
	_last_board = ""
	JavaScriptBridge.eval("nvAcctLoadBoard()", true)


func push_invasion(plan: String) -> void:
	if not OS.has_feature("web") or not configured() or not signed_in:
		return
	if plan == "" or plan == _last_invasion_push:
		return
	var sent: Variant = JavaScriptBridge.eval("nvAcctPushInvasion(" + JSON.stringify(plan) + ")", true)
	if str(sent) != "1":
		return
	_last_invasion_push = plan


func search_invasions() -> void:
	if not OS.has_feature("web") or not configured() or not signed_in:
		invasions_arrived.emit([])
		return
	JavaScriptBridge.eval("nvAcctSearchInvasions()", true)


func _poll() -> void:
	var raw: Variant = JavaScriptBridge.eval("nvAcctState()", true)
	var text := str(raw)
	if text == "" or text == "null":
		return
	var parts := text.split("<<NV>>", true)
	if parts.size() < 7:
		return
	var status := str(parts[1])
	var uid := str(parts[2])
	var name := str(parts[3])
	var mail := str(parts[4])
	var err := str(parts[5])
	var save_text := str(parts[6])
	var was_signed := signed_in
	var uid_changed := uid != _uid
	var changed := status != _status or uid_changed or err != last_error or name != display_name
	_status = status
	_uid = uid
	display_name = name
	email = mail
	last_error = err
	signed_in = status == "signed" and uid != ""
	if signed_in and uid_changed:
		hold_push = true
		profile_ready = false
		_last_push = ""
		_last_save = ""
		_last_profile = ""
		_last_profile_push = ""
	if not signed_in:
		hold_push = true
		profile_ready = false
		_last_invasion_push = ""
		_last_save = ""
		if was_signed:
			_last_push = ""
			_last_profile = ""
			_last_profile_push = ""
	if changed:
		account_changed.emit()
	if save_text != "" and save_text != _last_save:
		_last_save = save_text
		var parsed: Variant = JSON.parse_string(save_text)
		if parsed is Dictionary:
			hold_push = false
			save_arrived.emit(parsed)
		else:
			last_error = "Could not read the saved game."
			account_changed.emit()
	if parts.size() < 9:
		return
	var profile_text := str(parts[7])
	var board_text := str(parts[8])
	if signed_in and profile_text != "" and profile_text != _last_profile:
		_last_profile = profile_text
		var profile_parsed: Variant = JSON.parse_string(profile_text)
		if profile_parsed is Dictionary:
			profile_ready = true
			profile_arrived.emit(profile_parsed)
		else:
			last_error = "Could not read the profile."
			account_changed.emit()
	if board_text != "" and board_text != _last_board:
		_last_board = board_text
		var board_parsed: Variant = JSON.parse_string(board_text)
		if board_parsed is Array:
			board_arrived.emit(board_parsed)
		else:
			last_error = "Could not load the ranking."
			account_changed.emit()
	if parts.size() < 10:
		return
	var found_text := str(parts[9])
	if found_text == "":
		return
	var found_parsed: Variant = JSON.parse_string(found_text)
	if found_parsed is Array:
		invasions_arrived.emit(found_parsed)
	else:
		invasions_arrived.emit([])
