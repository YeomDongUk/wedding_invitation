(function () {
  'use strict';

  var SUPABASE_URL = 'https://lnrhqjevrinwhscezgap.supabase.co';
  var SUPABASE_KEY = 'sb_publishable_d8e6QEHycHVEWWAk0BpudA_Z6g-tNYZ';
  var TABLE = 'messages_dev'; // prod deploy 시 'messages'로 변경

  var supabase = window.supabase.createClient(SUPABASE_URL, SUPABASE_KEY);

  // ── Session ID ──
  function getSessionId() {
    var id = localStorage.getItem('session_id');
    if (!id) {
      id = crypto.randomUUID();
      localStorage.setItem('session_id', id);
    }
    return id;
  }

  var sessionId = getSessionId();
  var messagesEl = document.getElementById('messages');
  var inputEl = document.getElementById('msg-input');
  var sendBtn = document.getElementById('send-btn');

  // ── Scale ──
  function setScale() {
    document.documentElement.style.setProperty('--s', Math.min(1, innerWidth / 1125));
  }
  window.addEventListener('resize', setScale);

  // ── Header height ──
  var header = document.getElementById('gb-header');
  function setHeaderHeight() {
    var w = Math.min(innerWidth, 1125);
    header.style.height = (w * 266 / 1125) + 'px';
  }
  setHeaderHeight();
  window.addEventListener('resize', setHeaderHeight);

  // ── Render message ──
  function renderMessage(msg) {
    var isMine = msg.session_id === sessionId;
    var row = document.createElement('div');
    row.className = 'msg-row ' + (isMine ? 'mine' : 'others');

    var bubble = document.createElement('div');
    bubble.className = 'bubble ' + (isMine ? 'mine' : 'others');
    bubble.textContent = msg.content;

    row.appendChild(bubble);
    return row;
  }

  function scrollToBottom() {
    messagesEl.scrollTop = messagesEl.scrollHeight;
  }

  // ── Fetch messages (asc order) ──
  async function loadMessages() {
    var { data, error } = await supabase
      .from(TABLE)
      .select('id, session_id, content, created_at')
      .order('created_at', { ascending: true });

    if (error) {
      console.error('[GuestBook] fetch error:', error);
      return;
    }

    data.forEach(function (msg) {
      messagesEl.appendChild(renderMessage(msg));
    });
    scrollToBottom();
  }

  // ── Realtime subscribe ──
  var channel = null;

  function subscribe() {
    if (channel) {
      supabase.removeChannel(channel);
    }
    channel = supabase
      .channel(TABLE)
      .on('postgres_changes', { event: 'INSERT', schema: 'public', table: TABLE }, function (payload) {
        messagesEl.appendChild(renderMessage(payload.new));
        scrollToBottom();
      })
      .subscribe(function (status, err) {
        console.log('[Realtime]', status, err || '');
      });
  }

  // iOS Safari 백그라운드 복귀 시 재연결
  document.addEventListener('visibilitychange', function () {
    if (document.visibilityState === 'visible') {
      messagesEl.innerHTML = '';
      loadMessages();
      subscribe();
    }
  });

  // ── Submit ──
  var submitChain = Promise.resolve();

  function sendMessage() {
    var content = inputEl.value.trim();
    if (!content) return;

    inputEl.value = '';

    submitChain = submitChain.then(function () {
      return supabase.from(TABLE).insert({
        session_id: sessionId,
        content: content
      }).then(function (res) {
        if (res.error) console.error('[GuestBook] submit error:', res.error);
      });
    });
  }

  sendBtn.addEventListener('click', sendMessage);
  inputEl.addEventListener('keydown', function (e) {
    if (e.key === 'Enter' && !e.isComposing) sendMessage();
  });

  // ── Init ──
  loadMessages();
  subscribe();
})();
