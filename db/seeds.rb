fvg = Setup.create(name: "FPFVG", description: "Retracement to first=presented fair value gap after 9:30 open")

Trade.create(date: DateTime.now, ticker: "NQ", direction: "long", entry_price: 29090.75, exit_price: 29127.50, notes: "", setup: fvg)
