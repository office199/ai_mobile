

export const Reviews = () => {
  return (
    <div>
      <h2 className="text-2xl font-bold mb-6">Reviews & Feedback</h2>
      
      <div className="grid gap-4">
        {[1, 2, 3, 4, 5].map((item) => (
          <div key={item} className="bg-white dark:bg-gray-800 p-4 rounded-lg shadow flex justify-between items-start">
            <div>
              <div className="flex items-center space-x-2 mb-2">
                <span className="font-bold text-lg">Customer {item}</span>
                <span className="text-gray-500">→</span>
                <span className="font-semibold text-indigo-500">Astrologer {item}</span>
                <span className="text-yellow-500 font-bold ml-4">★★★★★</span>
              </div>
              <p className="text-gray-700 dark:text-gray-300">
                Very accurate predictions! Highly recommend having a video call session. The interface was very smooth.
              </p>
            </div>
            <button className="text-red-500 hover:text-red-700">Delete</button>
          </div>
        ))}
      </div>
    </div>
  );
};
