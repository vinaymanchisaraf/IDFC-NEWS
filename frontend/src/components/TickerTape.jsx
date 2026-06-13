import React, { useEffect, useRef, memo } from 'react';

function TickerTape() {
  const container = useRef();

  useEffect(() => {
    // Avoid appending multiple times in React strict mode
    if (container.current && container.current.querySelector("script")) return;

    const script = document.createElement("script");
    script.src = "https://s3.tradingview.com/external-embedding/embed-widget-ticker-tape.js";
    script.type = "text/javascript";
    script.async = true;
    script.innerHTML = `
      {
      "symbols": [
        {
          "proName": "BSE:IDFCFIRSTB",
          "description": "IDFC FIRST BANK"
        },
        {
          "proName": "BSE:SENSEX",
          "description": "BSE SENSEX"
        },
        {
          "proName": "NSE:BANKNIFTY",
          "description": "BANK NIFTY"
        },
        {
          "proName": "BSE:HDFCBANK",
          "description": "HDFC BANK"
        },
        {
          "proName": "BSE:SBIN",
          "description": "SBI"
        },
        {
          "proName": "BSE:KOTAKBANK",
          "description": "KOTAK BANK"
        },
        {
          "proName": "BSE:RELIANCE",
          "description": "RELIANCE"
        },
        {
          "proName": "NSE:GOLDBEES",
          "description": "GOLD (₹)"
        },
        {
          "proName": "NSE:SILVERBEES",
          "description": "SILVER (₹)"
        },
        {
          "proName": "FX_IDC:USDINR",
          "description": "USD/INR"
        }
      ],
      "showSymbolLogo": true,
      "colorTheme": "light",
      "isTransparent": false,
      "displayMode": "regular",
      "locale": "in"
    }`;

    if (container.current) {
      container.current.appendChild(script);
    }
  }, []);

  return (
    <div
      className="tradingview-widget-container"
      ref={container}
      style={{ width: '100%', borderBottom: '2px solid #9C1D26', zIndex: 10 }}
    >
      <div className="tradingview-widget-container__widget"></div>
    </div>
  );
}

export default memo(TickerTape);
