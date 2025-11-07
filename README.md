# Benjamin CORBEN - FXTM Forex Tracker App Documentation

## 1. How to Run the App

To run the FXTM Forex Tracker App, follow the steps below:

1. **Clone the repository** and open it in your preferred IDE.
2. **Create a `.env` file** in the `assets` folder and add your Finnhub API key as follows:
    ```
    API_KEY=your_api_key_here
    ```
3. **Install dependencies** by running:
    ```bash
    flutter pub get
    ```
4. **Run the app** using the following command:
    ```bash
    flutter run
    ```

The app will use the API key in the `.env` file to authenticate with the Finnhub API for real-time data streaming and historical data fetching.

---

## 2. Storing Events Locally to Retrace History

Since accessing real-time and historical data through the Finnhub API requires multiple API calls, and many of these calls are limited in the free plan, I decided to store key data locally to bypass premium API calls and maintain an accessible history.

### Reasons for Storing Locally:
- **API Limitations**: To avoid exceeding the API's free tier limits and reduce unnecessary calls.
- **Offline Access**: Allows the app to function and display recent data even when there's no internet connection.
- **Performance**: Retrieving historical data from the local database is faster than fetching it from the API.

The events are stored locally in a database to maintain a history of forex prices, providing a seamless user experience even when internet connectivity is poor.

---

## 3. Choices for Storing Data Locally

In the app, I decided to store **all forex data** rather than only the most recent events. This decision was made to ensure flexibility in the future and to provide detailed historical data for users to explore.

### What to Store:
- **Forex Price Data**: Including real-time price updates, price change percentages, and timestamps.
- **Historical Data**: All historical data, such as price highs, lows, and trading volume, are stored to allow users to explore trends over time.

### Why Save All the Data:
- **Flexibility**: Storing all the data enables the app to offer more features in the future, such as comparing trends over long periods or conducting advanced analysis.
- **Detailed History**: Users can interact with more comprehensive data, adjusting the time range and viewing complete price trends.
- **Avoiding API Overload**: By caching all data locally, the app reduces the need to repeatedly hit the API, making it more efficient.

---

## 4. Key Features of the App

### Real-Time Data Streaming
- Uses WebSockets to get live forex updates. The app listens for incoming messages and updates the UI in real-time.

### API Key Management
- The API key is stored securely in a `.env` file (loaded with `flutter_dotenv`), avoiding hardcoded keys and ensuring security.

### Interactive Historical Graphs
- Historical data is displayed using the `fl_chart` library, with interactive graphs that allow users to adjust timeframes.

### Caching and State Management
- `Provider` is used for state management, ensuring that the UI reacts to real-time data updates. Caching with `SharedPreferences` ensures data persistence.

### Error Handling and User Feedback
- The app captures errors (e.g., network or API failures) and provides user-friendly feedback, improving the overall user experience.

---

## Screenshots

### Forex Screen:
![Markets Screen](link-to-screenshot)

### History Screen:
![History Screen](link-to-screenshot)
