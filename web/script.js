let currentUserName = "Mani Kandan Iron";

function doLogin() {
  const email = document.getElementById('login-email').value;
  if(email) { currentUserName = email.split('@')[0]; }
  updateProfileName();
  showScreen('home-screen');
}

function doSignup() {
  const name = document.getElementById('signup-name').value;
  if(name) { currentUserName = name; }
  updateProfileName();
  showScreen('home-screen');
}

function updateProfileName() {
  const capName = currentUserName.charAt(0).toUpperCase() + currentUserName.slice(1);
  document.getElementById('profile-main-name').innerText = capName;
  document.getElementById('profile-appbar-name').innerText = capName;
  document.getElementById('edit-name-input').value = capName;
  
  const myPostName = document.getElementById('my-post-name');
  if(myPostName) myPostName.innerText = capName;
}

function saveProfile() {
  const newName = document.getElementById('edit-name-input').value;
  if(newName) { currentUserName = newName; updateProfileName(); }

  const bioText = document.getElementById('edit-bio-input').value;
  const bioElement = document.getElementById('profile-bio');
  if(bioElement) {
     if(bioText.trim() !== "") {
         bioElement.innerText = bioText;
         bioElement.style.display = 'block';
     } else {
         bioElement.style.display = 'none';
     }
  }

  const locInput = document.getElementById('edit-location-input');
  const locTextEl = document.getElementById('profile-location-text');
  if (locInput && locTextEl && locInput.value.trim() !== '') {
      locTextEl.innerText = locInput.value.trim();
  }

  showScreen('profile-screen');
}

function doLink(btn, isPrivate) {
  event.stopPropagation();
  flashIcon(btn);
  if(btn.classList.contains('linked')) {
     btn.innerHTML = "Link <i class='fa-solid fa-link'></i>";
     btn.classList.remove('linked');
  } else {
     btn.innerHTML = isPrivate ? "Requested <i class='fa-solid fa-clock'></i>" : "Linked <i class='fa-solid fa-check'></i>";
     if(!isPrivate) btn.classList.add('linked');
  }
}

function showScreen(screenId) {
  try {
     if(typeof event !== 'undefined' && event && event.currentTarget) { flashIcon(event.currentTarget); }
  } catch(e) {}
  
  setTimeout(() => {
    document.querySelectorAll('.screen').forEach(s => s.classList.remove('active'));
    document.getElementById(screenId).classList.add('active');
    updateGlobalNavVisibility(screenId);
  }, 100);
}

function doLogout() {
  document.getElementById('login-email').value = '';
  document.getElementById('signup-name').value = '';
  showScreen('login-screen');
}

function updateGlobalNavVisibility(screenId) {
  const bNav = document.getElementById('global-bottom-nav');
  if(screenId === 'home-screen' || screenId === 'workers-screen' || screenId === 'messages-screen' || screenId === 'profile-screen' || screenId === 'other-profile-screen') {
     bNav.style.display = 'flex';
  } else {
     bNav.style.display = 'none';
  }
}

function navTo(screenId) {
  document.querySelectorAll('.nav-item').forEach(n => n.classList.remove('active'));
  if(typeof event !== 'undefined' && event && event.currentTarget && event.currentTarget.classList && event.currentTarget.classList.contains('nav-item')) {
      event.currentTarget.classList.add('active');
      flashIcon(event.currentTarget);
  }
  if(screenId === 'home-screen') {
     document.getElementById('nav-btn-home').classList.add('active');
     document.getElementById('feed-container').scrollTop = 0;
  } else if (screenId === 'workers-screen') {
     document.getElementById('nav-btn-workers').classList.add('active');
     renderWorkers();
  } else if (screenId === 'messages-screen') {
     document.getElementById('nav-btn-messages').classList.add('active');
  } else if (screenId === 'profile-screen') {
     const profBtn = document.getElementById('nav-btn-profile');
     if (profBtn) profBtn.classList.add('active');
  }
  setTimeout(() => {
    document.querySelectorAll('.screen').forEach(s => s.classList.remove('active'));
    document.getElementById(screenId).classList.add('active');
    updateGlobalNavVisibility(screenId);
  }, 100);
}

function openChat(name, initial, colorClass) {
   // Prevent opening chat if dealing with Unknown block
   if(name === 'Unknown User') return;
   
   document.getElementById('chat-header-name').innerText = name;
   const img = document.getElementById('chat-header-img');
   img.className = "avatar " + colorClass;
   img.innerText = initial;
   showScreen('chat-screen');
}

// OTHER PROFILE LOGIC
function openOtherProfile(name, initial, colorClass, location) {
    if(name === 'Unknown User') return;
    document.getElementById('other-appbar-name').innerText = name;
    document.getElementById('other-main-name').innerText = name;
    document.getElementById('other-post-title').innerText = name;
    
    const locEl = document.getElementById('other-location-text');
    if (locEl) {
        locEl.innerText = location || getPersonLocation(name);
    }

    const pic = document.getElementById('other-profile-pic');
    pic.className = "profile-pic " + colorClass;
    pic.innerText = initial;
    
    // reset link btn
    const btn = document.getElementById('other-link-btn');
    btn.innerHTML = "<i class='fa-solid fa-link'></i> Link";
    btn.classList.remove('linked');
    
    showScreen('other-profile-screen');
}


function openCommentModal() {
  if (event && event.currentTarget) flashIcon(event.currentTarget);
  document.getElementById('comment-modal').style.display = 'flex';
}
function closeCommentModal() {
  document.getElementById('comment-modal').style.display = 'none';
}

function openCreatePostModal() {
  flashIcon(event.currentTarget);
  document.getElementById('create-post-modal').style.display = 'flex';
}


// CHAT LIST MENU && LOGIC
let currentContextChatEl = null;

function openChatUserActions(e, name, element) {
  e.preventDefault(); // allow right click / long press override
  currentContextChatEl = element;
  
  const isPinned = element.classList.contains('pinned');
  const isBlocked = element.classList.contains('blocked');

  const mainName = isBlocked ? "Unknown User" : name;
  document.getElementById('chat-action-name').innerText = mainName;
  
  document.getElementById('chat-action-pin-text').innerText = isPinned ? "Unpin" : "Pin";
  
  document.getElementById('chat-user-modal').style.display = 'flex';
}

function handleChatAction(action) {
  if(!currentContextChatEl) return;
  const modal = document.getElementById('chat-user-modal');
  
  if (action === 'delete') {
      currentContextChatEl.remove();
  } 
  else if (action === 'pinToggle') {
      const isPinned = currentContextChatEl.classList.contains('pinned');
      const titleEl = currentContextChatEl.querySelector('h4');
      
      if(isPinned) {
          currentContextChatEl.classList.remove('pinned');
          const pIcon = titleEl.querySelector('.pin-icon');
          if(pIcon) pIcon.remove();
          // Move to bottom of the container
          currentContextChatEl.parentNode.appendChild(currentContextChatEl);
      } else {
          currentContextChatEl.classList.add('pinned');
          titleEl.innerHTML += ' <i class="fa-solid fa-thumbtack pin-icon" style="color:#64748b; font-size:12px; margin-left:5px; transform:rotate(45deg);"></i>';
          // Move to top of the container
          currentContextChatEl.parentNode.prepend(currentContextChatEl);
      }
  }
  else if (action === 'block') {
      currentContextChatEl.classList.add('blocked');
      currentContextChatEl.classList.remove('pinned'); // automatically unpin if blocked
      const titleEl = currentContextChatEl.querySelector('h4');
      titleEl.innerHTML = 'Unknown User';
      titleEl.style.color = "#94a3b8";
      currentContextChatEl.querySelector('.avatar').innerText = "?";
      currentContextChatEl.querySelector('.avatar').style.backgroundColor = "#e2e8f0";
      currentContextChatEl.querySelector('.avatar').style.color = "white";
  }
  
  modal.style.display = 'none';
}


// Message Bubble Menu
function openMsgActions(e) {
  e.preventDefault();
  document.getElementById('msg-action-modal').style.display = 'flex';
}

function flashIcon(element) {
  let target = element.querySelector('i') || element;
  if(target && target.classList) {
    target.classList.remove('react-anim');
    void target.offsetWidth;
    target.classList.add('react-anim');
  }
}

function toggleLike(btn) {
  flashIcon(btn);
  btn.classList.toggle('liked');
  const icon = btn.querySelector('i');
  if (btn.classList.contains('liked')) {
    icon.classList.remove('fa-regular');
    icon.classList.add('fa-solid');
  } else {
    icon.classList.remove('fa-solid');
    icon.classList.add('fa-regular');
  }
}

function toggleSearch(forceClose = false) {
  const searchContainer = document.getElementById('search-bar-container');
  const feedContainer = document.getElementById('feed-container');
  const resList = document.getElementById('search-results-list');
  if (event && event.currentTarget && !forceClose) { flashIcon(event.currentTarget); }
  
  if (forceClose || searchContainer.style.display === 'block') {
    searchContainer.style.display = 'none';
    feedContainer.style.paddingTop = '15px';
    if(resList) resList.style.display = 'none';
  } else {
    searchContainer.style.display = 'block';
    searchContainer.querySelector('input').focus();
    feedContainer.style.paddingTop = '5px';
  }
}

const friendsDatabase = [
  "AKILAN B","AKSHAYA LAKSHMI S","BAREETH B","CHANDRU R","DEEPA ROSHINI V","DHYANESH S V","DURGA R","ELAKKIYAN E","GOKUL K","HARISHA S","JANANI M",
  "JAYASRI S","JESSICA ROSSLIN P","JOHNSON ANTONY J","KABILAN T","KANMANI P","KARTHIKA C","KAVIPRIYA A","KEERTHANA K","KIRUBA SHREE P","KOWSHIKA A",
  "LAKSHANA PRIYA K","LAKSHMI PRIYA G","LAKSHMILAVANYA N","LOGESHWARAN G","LOKHI RAJAN R","MADHUSRI M","MANIKANDAN G","MANIKANDAN R","MANO RANJAN P",
  "MOHAMED AZFAR YOUSUF A","MONIKA R J","MUHILAN K","NAVANEETHA R","NAVEEN E","NAVEEN KUMAR A C","NAVEEN RAJ K","NAVEENKUMAR G","PADMAPRIYA R N",
  "PRADHIKSHA S","PRIYADHARSHAN A","RESHMA J","RITHIKA K","SANJAY KUMAR R","SANTHOSH K","SAROJINI BANU P","SHARMILI N","SHRI KIRUTHIKA B M",
  "SHRIRAAM K C","SIVA ABINESH S","SRI AAKASH A","SRINIVASAN V","SUBRAMANI R","SURENDAR G","VAISHNAVI J","VEERAHARISH R","VISHNU G","VISHVA M",
  "VISVESHWARAN R","VYSHALI S","PRATHIKSHA G","RAKSHANA S"
];
const bgColors = ["blue-bg", "green-bg", "orange-bg", "accent-bg"];

function handleSearch() {
   const q = document.getElementById('global-search-input').value.toLowerCase().trim();
   const resList = document.getElementById('search-results-list');
   resList.innerHTML = '';
   if(q.length === 0) { resList.style.display = 'none'; return; }
   
   const matches = friendsDatabase.filter(name => name.toLowerCase().includes(q));
   if(matches.length === 0) {
       resList.style.display = 'block';
       resList.innerHTML = '<div style="padding:15px; color:#64748b; font-size:14px; text-align:center;">No people found</div>';
       return; 
   }
   
   resList.style.display = 'block';
   matches.forEach((name, i) => {
       const initial = name.charAt(0).toUpperCase();
       const colorClass = bgColors[i % bgColors.length];
       const personLoc = getPersonLocation(name);
       
       const item = document.createElement('div');
       item.className = 'search-result-item';
       item.innerHTML = `<div class="avatar ${colorClass}">${initial}</div><div><div style="font-weight:600; font-size:15px; color:#1e293b;">${name}</div><div style="font-size:12px; color:#64748b;"><i class="fa-solid fa-location-dot" style="color:var(--primary);"></i> ${personLoc}</div></div>`;
       
       item.onclick = function() {
           document.getElementById('global-search-input').value = '';
           toggleSearch(true);
           openOtherProfile(name, initial, colorClass, personLoc);
       };
       resList.appendChild(item);
   });
}

// ==========================================
// LOCATION SELECTION & WORKERS FEATURE
// ==========================================

const availableLocations = [
  "All Locations",
  "T. Nagar, Chennai",
  "Adyar, Chennai",
  "Velachery, Chennai",
  "RS Puram, Coimbatore",
  "Anna Nagar, Madurai",
  "Fairlands, Salem",
  "Thillai Nagar, Trichy"
];

let selectedLocation = "All Locations";
let selectedWorkerCategory = "All";
let currentBookingWorkerId = null;
let selectedBookingSlot = "09:00 AM - 11:00 AM";
const myBookings = [];

function getPersonLocation(name) {
  const locs = availableLocations.slice(1);
  let hash = 0;
  for (let i = 0; i < name.length; i++) {
    hash = (hash * 31 + name.charCodeAt(i)) % 10000;
  }
  return locs[hash % locs.length];
}

const workersDatabase = [
  {
    id: 1,
    name: "Karthik Raja",
    trade: "Electrician",
    rating: 4.9,
    reviewsCount: 128,
    location: "T. Nagar, Chennai",
    distance: "1.2 km",
    experience: "8 yrs",
    jobsDone: "340+",
    rate: "₹250 / visit",
    available: true,
    phone: "+91 98401 22310",
    color: "blue-bg",
    about: "Licensed domestic and commercial electrician specializing in house wiring, MCB panel fixes, inverter installation, and ceiling fan/AC power points.",
    services: ["House Wiring", "MCB & Fuse Repair", "Fan & Light Fitting", "Inverter Setup", "Switchboard Repair"],
    reviews: [
      { user: "Arun Prasad", loc: "T. Nagar, Chennai", rating: 5.0, comment: "Fixed our main MCB trip within 20 minutes. Very polite and clean work." },
      { user: "Divya S", loc: "Adyar, Chennai", rating: 4.8, comment: "Installed 3 fans and LED lights neatly. Reasonable charges." }
    ]
  },
  {
    id: 2,
    name: "Murugan S",
    trade: "Plumber",
    rating: 4.8,
    reviewsCount: 96,
    location: "Adyar, Chennai",
    distance: "1.8 km",
    experience: "10 yrs",
    jobsDone: "410+",
    rate: "₹200 / visit",
    available: true,
    phone: "+91 98402 44190",
    color: "green-bg",
    about: "Experienced master plumber handling bathroom fittings, concealed pipe leak detection, motor & sump installation, and kitchen sink blockages.",
    services: ["Pipe Leak Repair", "Tap & Mixer Fitting", "Motor & Tank Setup", "Drain Unclogging", "Bathroom Fittings"],
    reviews: [
      { user: "Suresh Velan", loc: "Adyar, Chennai", rating: 5.0, comment: "Quickly detected the concealed bathroom leak and fixed it cleanly." },
      { user: "Meenakshi R", loc: "Velachery, Chennai", rating: 4.7, comment: "On time and replaced the kitchen sink mixer properly." }
    ]
  },
  {
    id: 3,
    name: "Senthil Kumar",
    trade: "Electrician",
    rating: 4.7,
    reviewsCount: 74,
    location: "RS Puram, Coimbatore",
    distance: "2.1 km",
    experience: "6 yrs",
    jobsDone: "215+",
    rate: "₹220 / visit",
    available: true,
    phone: "+91 97890 11245",
    color: "orange-bg",
    about: "Quick-response residential electrician for short-circuit troubleshooting, earthing checks, geyser wiring, and smart home switches.",
    services: ["Short Circuit Fix", "Earthing & Safety", "Geyser Wiring", "Smart Switches"],
    reviews: [
      { user: "Praveen K", loc: "RS Puram, Coimbatore", rating: 4.8, comment: "Very knowledgeable about earthing issues and solved voltage fluctuation." }
    ]
  },
  {
    id: 4,
    name: "Aravindhan P",
    trade: "Plumber",
    rating: 4.6,
    reviewsCount: 62,
    location: "Velachery, Chennai",
    distance: "2.5 km",
    experience: "7 yrs",
    jobsDone: "190+",
    rate: "₹230 / visit",
    available: false,
    phone: "+91 99405 67812",
    color: "blue-bg",
    about: "Specialist in overhead water tank cleaning, pressure pump installation, toilet flush repair, and RO water line connections.",
    services: ["Water Tank Setup", "Flush Tank Repair", "Pressure Pump", "RO Line Plumbing"],
    reviews: [
      { user: "Lakshmi N", loc: "Velachery, Chennai", rating: 4.6, comment: "Did a thorough job installing our booster pump." }
    ]
  },
  {
    id: 5,
    name: "Vignesh M",
    trade: "AC Mechanic",
    rating: 4.9,
    reviewsCount: 112,
    location: "Anna Nagar, Madurai",
    distance: "1.4 km",
    experience: "9 yrs",
    jobsDone: "380+",
    rate: "₹350 / visit",
    available: true,
    phone: "+91 96770 88921",
    color: "green-bg",
    about: "Split & window AC jet-wash servicing, gas refilling, PCB repair, and cooling performance diagnostics.",
    services: ["AC Jet Service", "Gas Refill", "AC Installation", "PCB Repair"],
    reviews: [
      { user: "Harish B", loc: "Anna Nagar, Madurai", rating: 5.0, comment: "Cooling is like brand new after foam jet cleaning." }
    ]
  },
  {
    id: 6,
    name: "Prakash V",
    trade: "Carpenter",
    rating: 4.8,
    reviewsCount: 53,
    location: "Fairlands, Salem",
    distance: "1.9 km",
    experience: "11 yrs",
    jobsDone: "270+",
    rate: "₹300 / visit",
    available: true,
    phone: "+91 94431 55209",
    color: "orange-bg",
    about: "Custom wood repairs, modular kitchen hinges, door lock alignment, wardrobe sliding tracks, and furniture assembly.",
    services: ["Door & Lock Repair", "Cupboard Hinges", "Furniture Assembly", "Sliding Channels"],
    reviews: [
      { user: "Anitha M", loc: "Fairlands, Salem", rating: 4.8, comment: "Fixed all our jammed wardrobe sliders cleanly." }
    ]
  },
  {
    id: 7,
    name: "Bala Krishnan",
    trade: "Plumber",
    rating: 4.9,
    reviewsCount: 84,
    location: "Thillai Nagar, Trichy",
    distance: "1.0 km",
    experience: "12 yrs",
    jobsDone: "460+",
    rate: "₹200 / visit",
    available: true,
    phone: "+91 98424 33108",
    color: "blue-bg",
    about: "Reliable 24/7 emergency plumbing repairs, PVC/CPVC pipe joints, borewell motor connections, and solar water heater piping.",
    services: ["Emergency Leak Fix", "CPVC Piping", "Solar Heater Pipe", "Borewell Connection"],
    reviews: [
      { user: "Karthikeyan R", loc: "Thillai Nagar, Trichy", rating: 5.0, comment: "Came on short notice and fixed a burst pipe immediately." }
    ]
  }
];

function showToast(message) {
  const toast = document.getElementById('toast-banner');
  const text = document.getElementById('toast-text');
  if (!toast || !text) return;
  text.innerText = message;
  toast.style.display = 'flex';
  clearTimeout(window._toastTimer);
  window._toastTimer = setTimeout(() => {
    toast.style.display = 'none';
  }, 3000);
}

function openLocationModal() {
  const list = document.getElementById('location-options-list');
  list.innerHTML = '';
  availableLocations.forEach(loc => {
    const isActive = loc === selectedLocation;
    const workerCount = loc === "All Locations"
      ? workersDatabase.length
      : workersDatabase.filter(w => w.location === loc).length;
    const peopleCount = loc === "All Locations"
      ? friendsDatabase.length
      : friendsDatabase.filter(n => getPersonLocation(n) === loc).length;

    const item = document.createElement('div');
    item.className = 'loc-option' + (isActive ? ' active' : '');
    item.innerHTML = `
      <div>
        <div style="font-weight:700; font-size:14px; color:#1e293b;">
          <i class="fa-solid fa-location-dot" style="color:${isActive ? 'var(--primary)' : '#64748b'}; margin-right:6px;"></i>${loc}
        </div>
        <div style="font-size:12px; color:#64748b; margin-top:2px;">${peopleCount} people • ${workerCount} workers</div>
      </div>
      ${isActive ? '<i class="fa-solid fa-circle-check" style="color:var(--primary); font-size:18px;"></i>' : '<i class="fa-regular fa-circle" style="color:#cbd5e1; font-size:18px;"></i>'}
    `;
    item.onclick = () => selectLocation(loc);
    list.appendChild(item);
  });
  document.getElementById('location-modal').style.display = 'flex';
}

function closeLocationModal() {
  document.getElementById('location-modal').style.display = 'none';
}

function selectLocation(loc) {
  selectedLocation = loc;
  document.querySelectorAll('.active-location-label').forEach(el => {
    el.innerText = loc;
  });
  filterHomeFeedByLocation();
  renderWorkers();
  closeLocationModal();
  showToast(`Location set to ${loc}`);
}

function filterHomeFeedByLocation() {
  const cards = document.querySelectorAll('#feed-container .post-card[data-location]');
  cards.forEach(card => {
    const cardLoc = card.getAttribute('data-location');
    if (selectedLocation === 'All Locations' || cardLoc === selectedLocation) {
      card.style.display = '';
    } else {
      card.style.display = 'none';
    }
  });
}

function selectWorkerCategory(cat, btn) {
  selectedWorkerCategory = cat;
  document.querySelectorAll('#worker-categories .cat-chip').forEach(c => c.classList.remove('active'));
  if (btn) btn.classList.add('active');
  renderWorkers();
}

function getTradeIcon(trade) {
  if (trade === 'Electrician') return 'fa-bolt';
  if (trade === 'Plumber') return 'fa-faucet-drip';
  if (trade === 'Carpenter') return 'fa-hammer';
  if (trade === 'AC Mechanic') return 'fa-snowflake';
  return 'fa-screwdriver-wrench';
}

function renderWorkers() {
  const container = document.getElementById('workers-list');
  if (!container) return;
  const searchEl = document.getElementById('worker-search-input');
  const query = searchEl ? searchEl.value.toLowerCase().trim() : '';

  const filtered = workersDatabase.filter(w => {
    const matchLoc = selectedLocation === 'All Locations' || w.location === selectedLocation;
    const matchCat = selectedWorkerCategory === 'All' || w.trade === selectedWorkerCategory;
    const matchQuery = !query ||
      w.name.toLowerCase().includes(query) ||
      w.trade.toLowerCase().includes(query) ||
      w.location.toLowerCase().includes(query);
    return matchLoc && matchCat && matchQuery;
  });

  if (filtered.length === 0) {
    container.innerHTML = `
      <div class="post-card" style="text-align:center; padding:30px 15px;">
        <i class="fa-solid fa-magnifying-glass-location" style="font-size:32px; color:#94a3b8; margin-bottom:10px;"></i>
        <h4 style="color:#1e293b; margin-bottom:6px;">No workers found</h4>
        <p style="font-size:13px; color:#64748b; margin-bottom:14px;">No ${selectedWorkerCategory === 'All' ? 'workers' : selectedWorkerCategory} available in ${selectedLocation}.</p>
        <button class="link-btn" onclick="selectLocation('All Locations')">Show All Locations</button>
      </div>
    `;
    return;
  }

  container.innerHTML = '';
  filtered.forEach(w => {
    const initial = w.name.split(' ').map(p => p[0]).join('').slice(0, 2).toUpperCase();
    const card = document.createElement('div');
    card.className = 'worker-card';
    card.innerHTML = `
      <div class="worker-card-top" onclick="openWorkerDetail(${w.id})">
        <div class="worker-avatar ${w.color}">
          ${initial}
          <span class="worker-verified" title="Verified"><i class="fa-solid fa-check"></i></span>
        </div>
        <div class="worker-meta">
          <div class="worker-name-row">
            <h4>${w.name}</h4>
            <span class="rating-badge"><i class="fa-solid fa-star"></i> ${w.rating.toFixed(1)} (${w.reviewsCount})</span>
          </div>
          <div class="worker-trade-row">
            <span class="trade-badge"><i class="fa-solid ${getTradeIcon(w.trade)}"></i> ${w.trade}</span>
            <span>${w.experience} exp • ${w.rate}</span>
          </div>
          <div class="worker-loc-row">
            <span><i class="fa-solid fa-location-dot" style="color:var(--primary);"></i> ${w.location} (${w.distance})</span>
            <span class="avail-dot ${w.available ? 'online' : 'busy'}">
              <i class="fa-solid fa-circle" style="font-size:7px;"></i> ${w.available ? 'Available' : 'Busy'}
            </span>
          </div>
        </div>
      </div>
      <div class="worker-actions">
        <button class="btn-outline" onclick="openWorkerDetail(${w.id})"><i class="fa-regular fa-eye"></i> View Details</button>
        <button class="btn-book" onclick="openBookingModal(${w.id})"><i class="fa-solid fa-calendar-check"></i> Book Now</button>
      </div>
    `;
    container.appendChild(card);
  });
}

function openWorkerDetail(workerId) {
  const w = workersDatabase.find(item => item.id === workerId);
  if (!w) return;
  const initial = w.name.split(' ').map(p => p[0]).join('').slice(0, 2).toUpperCase();

  document.getElementById('detail-rating-pill').innerHTML = `<i class="fa-solid fa-star"></i> ${w.rating.toFixed(1)} (${w.reviewsCount})`;

  const detailHtml = `
    <div class="detail-hero">
      <div class="worker-avatar ${w.color}" style="width:68px; height:68px; font-size:24px; border:3px solid rgba(255,255,255,0.8);">
        ${initial}
        <span class="worker-verified"><i class="fa-solid fa-check"></i></span>
      </div>
      <div style="flex:1;">
        <h2 style="font-size:21px; margin-bottom:4px;">${w.name}</h2>
        <div style="font-size:13px; opacity:0.95; margin-bottom:4px;">
          <i class="fa-solid ${getTradeIcon(w.trade)}"></i> ${w.trade} • ${w.available ? 'Available Today' : 'Next Slot Tomorrow'}
        </div>
        <div style="font-size:12px; opacity:0.9;">
          <i class="fa-solid fa-location-dot"></i> ${w.location} (${w.distance} away)
        </div>
      </div>
    </div>

    <div class="detail-stats-grid">
      <div>
        <div class="detail-stat-val">${w.experience}</div>
        <div class="detail-stat-lbl">Experience</div>
      </div>
      <div>
        <div class="detail-stat-val">${w.jobsDone}</div>
        <div class="detail-stat-lbl">Jobs Done</div>
      </div>
      <div>
        <div class="detail-stat-val" style="color:var(--primary);">${w.rate}</div>
        <div class="detail-stat-lbl">Visit Charge</div>
      </div>
    </div>

    <div class="detail-section">
      <h4>About &amp; Contact</h4>
      <p style="font-size:13px; color:#475569; line-height:1.5; margin-bottom:10px;">${w.about}</p>
      <div style="display:flex; justify-content:space-between; font-size:13px; color:#1e293b; background:#f8fafc; padding:10px; border-radius:10px;">
        <span><i class="fa-solid fa-phone" style="color:var(--primary); margin-right:6px;"></i> ${w.phone}</span>
        <span style="color:#059669; font-weight:600;">Verified ID</span>
      </div>
    </div>

    <div class="detail-section">
      <h4>Services Offered</h4>
      <div class="service-tags">
        ${w.services.map(s => `<span class="service-tag"><i class="fa-solid fa-check" style="color:#10b981; margin-right:4px;"></i>${s}</span>`).join('')}
      </div>
    </div>

    <div class="detail-section">
      <h4>Customer Reviews (${w.reviewsCount})</h4>
      ${w.reviews.map(r => `
        <div class="review-item">
          <div style="display:flex; justify-content:space-between; align-items:center; margin-bottom:4px;">
            <b style="font-size:13px; color:#1e293b;">${r.user} <span style="font-weight:500; font-size:11px; color:#64748b;">• ${r.loc}</span></b>
            <span class="rating-badge" style="font-size:11px;"><i class="fa-solid fa-star"></i> ${r.rating.toFixed(1)}</span>
          </div>
          <p style="font-size:13px; color:#475569; line-height:1.4;">${r.comment}</p>
        </div>
      `).join('')}
    </div>
  `;

  document.getElementById('worker-detail-content').innerHTML = detailHtml;
  document.getElementById('detail-message-btn').onclick = () => openChat(w.name, initial, w.color);
  document.getElementById('detail-book-btn').onclick = () => openBookingModal(w.id);

  showScreen('worker-detail-screen');
}

function openBookingModal(workerId) {
  const w = workersDatabase.find(item => item.id === workerId);
  if (!w) return;
  currentBookingWorkerId = workerId;
  const initial = w.name.split(' ').map(p => p[0]).join('').slice(0, 2).toUpperCase();

  document.getElementById('booking-worker-summary').innerHTML = `
    <div class="worker-avatar ${w.color}" style="width:44px; height:44px; font-size:16px;">${initial}</div>
    <div style="flex:1;">
      <div style="font-weight:700; font-size:15px; color:#1e293b;">${w.name}</div>
      <div style="font-size:12px; color:#64748b;">${w.trade} • ${w.location} • <b style="color:var(--primary);">${w.rate}</b></div>
    </div>
    <span class="rating-badge"><i class="fa-solid fa-star"></i> ${w.rating.toFixed(1)}</span>
  `;

  const dateInput = document.getElementById('booking-date');
  if (dateInput && !dateInput.value) {
    dateInput.value = new Date().toISOString().split('T')[0];
  }
  const addrInput = document.getElementById('booking-address');
  if (addrInput) {
    addrInput.value = selectedLocation !== 'All Locations' ? selectedLocation : w.location;
  }

  document.getElementById('booking-modal').style.display = 'flex';
}

function closeBookingModal() {
  document.getElementById('booking-modal').style.display = 'none';
}

function selectBookingSlot(el, slot) {
  selectedBookingSlot = slot;
  document.querySelectorAll('#booking-slots .slot-chip').forEach(c => c.classList.remove('active'));
  el.classList.add('active');
}

function confirmBooking() {
  const w = workersDatabase.find(item => item.id === currentBookingWorkerId);
  if (!w) return;

  const issue = document.getElementById('booking-issue').value.trim() || `${w.trade} service`;
  const date = document.getElementById('booking-date').value || 'Today';
  const address = document.getElementById('booking-address').value.trim() || w.location;
  const phone = document.getElementById('booking-phone').value.trim() || '+91 98765 43210';

  const booking = {
    id: 'NO-' + Math.floor(1000 + Math.random() * 9000),
    workerName: w.name,
    trade: w.trade,
    rate: w.rate,
    issue,
    date,
    slot: selectedBookingSlot,
    address,
    phone,
    status: 'Confirmed'
  };
  myBookings.unshift(booking);
  updateBookingsBadge();
  document.getElementById('booking-issue').value = '';
  closeBookingModal();
  showToast(`Booked ${w.name} (#${booking.id})!`);
}

function updateBookingsBadge() {
  const badge = document.getElementById('bookings-count-badge');
  if (badge) badge.innerText = myBookings.length;
}

function openMyBookingsModal() {
  const list = document.getElementById('my-bookings-list');
  if (myBookings.length === 0) {
    list.innerHTML = `
      <div style="text-align:center; padding:30px 15px; color:#64748b;">
        <i class="fa-solid fa-calendar-xmark" style="font-size:32px; color:#cbd5e1; margin-bottom:10px;"></i>
        <p style="font-size:14px;">No bookings yet. Tap <b>Book Now</b> on any worker!</p>
      </div>
    `;
  } else {
    list.innerHTML = myBookings.map((b, idx) => `
      <div class="worker-card" style="margin-bottom:10px;">
        <div style="display:flex; justify-content:space-between; align-items:center; margin-bottom:6px;">
          <b style="font-size:15px; color:#1e293b;">${b.workerName} <span class="trade-badge">${b.trade}</span></b>
          <span style="background:#dcfce7; color:#15803d; font-size:11px; font-weight:700; padding:3px 8px; border-radius:10px;">${b.status}</span>
        </div>
        <div style="font-size:12px; color:#475569; line-height:1.6;">
          <div><b>Booking ID:</b> #${b.id} • <b>Charge:</b> ${b.rate}</div>
          <div><b>Work:</b> ${b.issue}</div>
          <div><b>When:</b> ${b.date} • ${b.slot}</div>
          <div><b>Location:</b> ${b.address}</div>
        </div>
        <div style="margin-top:8px; text-align:right;">
          <button onclick="cancelBooking(${idx})" style="background:#fef2f2; color:var(--accent); border:1px solid #fecdd3; padding:5px 10px; border-radius:8px; font-size:12px; font-weight:600;">Cancel Booking</button>
        </div>
      </div>
    `).join('');
  }
  document.getElementById('my-bookings-modal').style.display = 'flex';
}

function closeMyBookingsModal() {
  document.getElementById('my-bookings-modal').style.display = 'none';
}

function cancelBooking(index) {
  const removed = myBookings.splice(index, 1);
  updateBookingsBadge();
  openMyBookingsModal();
  if (removed.length) {
    showToast(`Cancelled booking #${removed[0].id}`);
  }
}

document.addEventListener('DOMContentLoaded', () => {
  renderWorkers();
  updateBookingsBadge();
});
