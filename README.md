# 021 Trade

Stock watchlist app made with Flutter. Uses BLoC for state managment and follows clean architecture (feature-first structure).

## What it does

- 3 watchlist tabs, each one shows diffrent stocks
- Drag to reorder stocks (long press the handle to move them around)



## Project structure

lib/
├── core/theme/          -- colors,theme & app widget
└── features/watchlist/
    ├── domain/          -- entities & repository
    ├── data/            -- models, sample data, repository
    └── presentation/    -- bloc, pages, widgets


## BLoC & logic flow


App opens with the first watchlist loaded — bloc gets a WatchlistStarted event and fetches stocks for tab 0. 
When you switch tabs bloc recieves TabChanged event with the tab index, then loads that tabs stocks.
Search just filters the already loaded list using SearchEvent, without any api call.

When you  reorder, Bloc gets a ReorderEvent with old and new index and updates the list. The order stays untill you switch tab or restart.

