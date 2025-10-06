// Simple Express skeleton for Vehicle Management MVP
// Note: This is a scaffold. Replace connection strings and secret keys before production.

const express = require('express');
const app = express();
const port = process.env.PORT || 3000;

app.use(express.json());

// --- Mock / placeholder middleware for auth ---
function authRequired(req, res, next) {
  // In production, verify JWT here
  next();
}

// --- Health ---
app.get('/api/health', (req, res) => {
  res.json({ status: 'ok', ts: new Date() });
});

// --- Vehicles (example endpoints) ---
app.get('/api/vehicles', authRequired, (req, res) => {
  // TODO: fetch from DB
  res.json({ data: [], message: 'List vehicles (implement DB)' });
});

app.post('/api/vehicles', authRequired, (req, res) => {
  // TODO: insert into DB
  res.status(201).json({ message: 'Create vehicle (implement DB)', payload: req.body });
});

// --- Rentals (check-out) ---
app.post('/api/rentals', authRequired, (req, res) => {
  // Expected: vehicle_id, client_name, km_start, start_datetime
  res.status(201).json({ message: 'Create rental (check-out) - implement DB', payload: req.body });
});

app.post('/api/rentals/:id/checkin', authRequired, (req, res) => {
  // Expected: km_end, end_datetime, notes
  res.json({ message: 'Check-in rental (implement DB)', rentalId: req.params.id, payload: req.body });
});

// --- Mileage ---
app.post('/api/mileage', authRequired, (req, res) => {
  // vehicle_id, log_date, km_reading
  res.status(201).json({ message: 'Record mileage (implement DB)', payload: req.body });
});

// --- Expenses ---
app.post('/api/expenses', authRequired, (req, res) => {
  res.status(201).json({ message: 'Create expense (implement DB)', payload: req.body });
});

// --- Reports (examples) ---
app.get('/api/reports/gastos', authRequired, (req, res) => {
  res.json({ data: [], message: 'Report gastos (implement DB)' });
});

app.get('/api/reports/quilometragem', authRequired, (req, res) => {
  res.json({ data: [], message: 'Report quilometragem (implement DB)' });
});

app.listen(port, () => {
  console.log(`Vehicle management backend listening at http://localhost:${port}`);
});
