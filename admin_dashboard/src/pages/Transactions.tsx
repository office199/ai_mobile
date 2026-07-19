

export const Transactions = () => {
  return (
    <div>
      <h2 className="text-2xl font-bold mb-6">Transactions & Payment Gateway</h2>
      
      <div className="bg-white dark:bg-gray-800 shadow rounded-lg overflow-hidden">
        <table className="min-w-full text-left border-collapse">
          <thead>
            <tr className="bg-gray-50 dark:bg-gray-700 border-b dark:border-gray-600">
              <th className="p-4 font-semibold">Txn ID</th>
              <th className="p-4 font-semibold">Date</th>
              <th className="p-4 font-semibold">Customer</th>
              <th className="p-4 font-semibold">Astrologer</th>
              <th className="p-4 font-semibold">Type</th>
              <th className="p-4 font-semibold">Amount</th>
              <th className="p-4 font-semibold">Status</th>
            </tr>
          </thead>
          <tbody>
            {[1, 2, 3, 4, 5, 6].map((item) => (
              <tr key={item} className="border-b dark:border-gray-700 hover:bg-gray-50 dark:hover:bg-gray-600">
                <td className="p-4">TXN-00{item}</td>
                <td className="p-4">2026-07-19 10:{item}0 AM</td>
                <td className="p-4">Customer {item}</td>
                <td className="p-4">Astrologer {item}</td>
                <td className="p-4">{item % 2 === 0 ? 'Super Chat / Gift' : 'Video Call'}</td>
                <td className="p-4 font-bold text-green-500">${(Math.random() * 50 + 10).toFixed(2)}</td>
                <td className="p-4"><span className="bg-green-100 text-green-800 text-xs px-2 py-1 rounded">Success</span></td>
              </tr>
            ))}
          </tbody>
        </table>
      </div>
    </div>
  );
};
