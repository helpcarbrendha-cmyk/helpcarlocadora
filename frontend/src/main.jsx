import React from 'react';
import ReactDOM from 'react-dom/client';

function Dashboard() {
  return (
    <div style={{ padding: 24, fontFamily: 'Arial, sans-serif' }}>
      <h1>Dashboard - Vehicle Management (MVP)</h1>
      <p>KPIs: veículos disponíveis, em rota, em manutenção, km total do mês, gastos do mês.</p>
      <ul>
        <li>Veículos disponíveis: --</li>
        <li>Veículos em rota: --</li>
        <li>Veículos em manutenção: --</li>
      </ul>
      <p>Use this skeleton to build pages: /vehicles, /rentals, /mileage, /expenses</p>
    </div>
  );
}

const root = ReactDOM.createRoot(document.getElementById('root'));
root.render(<Dashboard />);
