
import './App.css';
import { useState } from 'react';

function App() {
  const [counter, setCounter] = useState(0)
  return (
    <div className="App">
      <h1>Counter: {counter}</h1>
      <button onClick={() => setCounter(counter + 1)}>
        Increment Button
      </button>
      <button onClick={() => setCounter(counter - 1)}>
        Decrement Button
      </button>
    </div>
  );
}

export default App;
