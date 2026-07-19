

export const Dashboard = () => {
  return (
    <div>
      <h2 className="text-2xl font-bold mb-6">Dashboard Overview</h2>
      <div className="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-4 gap-6">
        <div className="bg-white dark:bg-gray-800 p-6 rounded-lg shadow">
          <h3 className="text-gray-500 dark:text-gray-400 text-sm font-medium">Total Customers</h3>
          <p className="text-3xl font-bold mt-2">1,245</p>
        </div>
        <div className="bg-white dark:bg-gray-800 p-6 rounded-lg shadow">
          <h3 className="text-gray-500 dark:text-gray-400 text-sm font-medium">Total Astrologers</h3>
          <p className="text-3xl font-bold mt-2">124</p>
        </div>
        <div className="bg-white dark:bg-gray-800 p-6 rounded-lg shadow">
          <h3 className="text-gray-500 dark:text-gray-400 text-sm font-medium">Active Live Streams</h3>
          <p className="text-3xl font-bold mt-2">12</p>
        </div>
        <div className="bg-white dark:bg-gray-800 p-6 rounded-lg shadow">
          <h3 className="text-gray-500 dark:text-gray-400 text-sm font-medium">Total Revenue</h3>
          <p className="text-3xl font-bold mt-2">$45,231</p>
        </div>
      </div>

      <div className="mt-8 grid grid-cols-1 lg:grid-cols-2 gap-6">
        <div className="bg-white dark:bg-gray-800 p-6 rounded-lg shadow">
          <h3 className="text-xl font-bold mb-4">Recent Transactions</h3>
          <ul className="space-y-4">
            <li className="flex justify-between items-center border-b dark:border-gray-700 pb-2">
              <div>
                <p className="font-medium">User #1029 paid for Video Call</p>
                <p className="text-sm text-gray-500">To: Astrologer #54</p>
              </div>
              <span className="text-green-500 font-bold">+$25.00</span>
            </li>
            <li className="flex justify-between items-center border-b dark:border-gray-700 pb-2">
              <div>
                <p className="font-medium">User #2243 sent Super Chat</p>
                <p className="text-sm text-gray-500">To: Astrologer #12</p>
              </div>
              <span className="text-green-500 font-bold">+$50.00</span>
            </li>
          </ul>
        </div>
        <div className="bg-white dark:bg-gray-800 p-6 rounded-lg shadow">
          <h3 className="text-xl font-bold mb-4">Live Astrologers</h3>
          <ul className="space-y-4">
            <li className="flex justify-between items-center border-b dark:border-gray-700 pb-2">
              <div className="flex items-center space-x-3">
                <div className="w-10 h-10 rounded-full bg-blue-500"></div>
                <div>
                  <p className="font-medium">Astro John</p>
                  <p className="text-sm text-gray-500">Vedic Astrology</p>
                </div>
              </div>
              <span className="bg-red-100 text-red-600 px-2 py-1 rounded text-xs font-bold animate-pulse">LIVE (120 viewers)</span>
            </li>
          </ul>
        </div>
      </div>
    </div>
  );
};
