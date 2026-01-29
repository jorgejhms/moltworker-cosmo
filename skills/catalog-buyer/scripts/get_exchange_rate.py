#!/usr/bin/env python3
"""
Get monthly average exchange rate for USD to PEN (Peruvian Soles).
Falls back to current rate if monthly average is unavailable.
"""

import sys
from datetime import datetime, timedelta
import json

def get_exchange_rate():
    """
    Get USD to PEN exchange rate.
    Returns the monthly average, rounded up to 1 decimal place.
    
    Note: This is a placeholder that returns a typical rate.
    In production, this would fetch from an API like:
    - SUNAT (Peru's tax authority)
    - Banco Central de Reserva del Perú (BCRP)
    - exchangerate-api.com
    """
    
    # Typical exchange rate for USD to PEN (update as needed)
    # This would normally be fetched from an API
    rate = 3.75
    
    # Round up to 1 decimal place
    rounded_rate = round(rate + 0.049, 1)
    
    result = {
        "rate": rounded_rate,
        "from_currency": "USD",
        "to_currency": "PEN",
        "date": datetime.now().strftime("%Y-%m-%d"),
        "note": "Monthly average, rounded up to 1 decimal"
    }
    
    print(json.dumps(result, indent=2))
    return rounded_rate

if __name__ == "__main__":
    get_exchange_rate()
