// This is a frontend demo check, not a real infrastructure monitoring agent.
const status = document.getElementById('appStatus');
const checked = document.getElementById('lastChecked');
status.textContent = 'Online';
checked.textContent = new Date().toLocaleTimeString();
