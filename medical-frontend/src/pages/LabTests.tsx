import { useState } from 'react'

interface LabTest {
  id: string
  name: string
  price: number
  description: string
}

const CATALOG: LabTest[] = [
  { id: 'cbc', name: 'Complete Blood Count (CBC)', price: 25, description: 'Measures various components of your blood.' },
  { id: 'lipid', name: 'Lipid Profile', price: 35, description: 'Cholesterol and triglyceride levels.' },
  { id: 'lft', name: 'Liver Function Test (LFT)', price: 40, description: 'Assesses liver health.' },
  { id: 'vitd', name: 'Vitamin D', price: 50, description: 'Checks Vitamin D levels.' },
]

export default function LabTests() {
  const [selected, setSelected] = useState<Record<string, boolean>>({})

  const total = Object.entries(selected).reduce((acc, [id, v]) => {
    if (!v) return acc
    const test = CATALOG.find(t => t.id === id)
    return acc + (test?.price ?? 0)
  }, 0)

  return (
    <div className="max-w-3xl mx-auto">
      <h2 className="text-2xl font-semibold mb-4">Book Lab Tests</h2>
      <div className="space-y-3">
        {CATALOG.map((t) => (
          <label key={t.id} className="flex items-start gap-4 border rounded-lg p-4 bg-white">
            <input type="checkbox" checked={!!selected[t.id]} onChange={(e) => setSelected({ ...selected, [t.id]: e.target.checked })} className="mt-1" />
            <div className="flex-1">
              <div className="flex items-center justify-between">
                <span className="font-medium">{t.name}</span>
                <span className="text-brand-700 font-semibold">${t.price}</span>
              </div>
              <p className="text-sm text-gray-600">{t.description}</p>
            </div>
          </label>
        ))}
      </div>
      <div className="mt-4 flex items-center justify-between">
        <span className="text-sm text-gray-600">Total</span>
        <span className="text-lg font-semibold">${total}</span>
      </div>
      <button className="mt-3 px-5 py-2 rounded bg-brand-600 text-white">Proceed</button>
    </div>
  )
}
