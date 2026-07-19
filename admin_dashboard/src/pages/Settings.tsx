

export const Settings = () => {
  return (
    <div>
      <h2 className="text-2xl font-bold mb-6">App Settings & Maintenance</h2>
      
      <div className="grid grid-cols-1 md:grid-cols-2 gap-6">
        <div className="bg-white dark:bg-gray-800 p-6 rounded-lg shadow">
          <h3 className="text-xl font-semibold mb-4">Payment Gateway Integration</h3>
          <form className="space-y-4">
            <div>
              <label className="block text-sm font-medium mb-1">Stripe Public Key</label>
              <input type="text" className="w-full border p-2 rounded dark:bg-gray-700 dark:border-gray-600" defaultValue="pk_test_12345..." />
            </div>
            <div>
              <label className="block text-sm font-medium mb-1">Stripe Secret Key</label>
              <input type="password" className="w-full border p-2 rounded dark:bg-gray-700 dark:border-gray-600" defaultValue="sk_test_12345..." />
            </div>
            <button type="button" className="bg-indigo-600 text-white px-4 py-2 rounded">Save Keys</button>
          </form>
        </div>

        <div className="bg-white dark:bg-gray-800 p-6 rounded-lg shadow">
          <h3 className="text-xl font-semibold mb-4">App Comic / UI Changes</h3>
          <form className="space-y-4">
            <div>
              <label className="block text-sm font-medium mb-1">App Primary Color</label>
              <input type="color" className="w-full h-10 border p-1 rounded dark:bg-gray-700 dark:border-gray-600" defaultValue="#4f46e5" />
            </div>
            <div>
              <label className="block text-sm font-medium mb-1">Promo Banner Text</label>
              <input type="text" className="w-full border p-2 rounded dark:bg-gray-700 dark:border-gray-600" defaultValue="50% Off on First Call!" />
            </div>
            <button type="button" className="bg-indigo-600 text-white px-4 py-2 rounded">Apply Changes</button>
          </form>
        </div>

        <div className="bg-white dark:bg-gray-800 p-6 rounded-lg shadow col-span-1 md:col-span-2">
          <h3 className="text-xl font-semibold mb-4">Maintenance Mode</h3>
          <div className="flex items-center justify-between">
            <p>Enable maintenance mode. This will prevent users and astrologers from logging in.</p>
            <label className="relative inline-flex items-center cursor-pointer">
              <input type="checkbox" className="sr-only peer" />
              <div className="w-11 h-6 bg-gray-200 peer-focus:outline-none rounded-full peer dark:bg-gray-700 peer-checked:after:translate-x-full peer-checked:after:border-white after:content-[''] after:absolute after:top-[2px] after:left-[2px] after:bg-white after:border-gray-300 after:border after:rounded-full after:h-5 after:w-5 after:transition-all dark:border-gray-600 peer-checked:bg-red-600"></div>
            </label>
          </div>
        </div>
      </div>
    </div>
  );
};
