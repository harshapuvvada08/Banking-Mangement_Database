import { useEffect, useRef, useState } from 'react'

export default function VideoCall() {
  const localRef = useRef<HTMLVideoElement | null>(null)
  const [error, setError] = useState<string | null>(null)
  const [muted, setMuted] = useState(false)
  const [cameraOn, setCameraOn] = useState(true)

  useEffect(() => {
    let stream: MediaStream
    async function init() {
      try {
        stream = await navigator.mediaDevices.getUserMedia({ video: true, audio: true })
        if (localRef.current) {
          localRef.current.srcObject = stream
        }
      } catch (e) {
        setError('Could not access camera/microphone')
      }
    }
    init()
    return () => {
      stream?.getTracks().forEach(t => t.stop())
    }
  }, [])

  function toggleMute() {
    const tracks = (localRef.current?.srcObject as MediaStream | null)?.getAudioTracks() ?? []
    tracks.forEach(t => (t.enabled = !t.enabled))
    setMuted((m) => !m)
  }

  function toggleCamera() {
    const tracks = (localRef.current?.srcObject as MediaStream | null)?.getVideoTracks() ?? []
    tracks.forEach(t => (t.enabled = !t.enabled))
    setCameraOn((c) => !c)
  }

  return (
    <div>
      <h2 className="text-2xl font-semibold mb-4">Video Consultation</h2>
      <div className="grid md:grid-cols-2 gap-4">
        <div className="aspect-video bg-black rounded overflow-hidden">
          <video ref={localRef} autoPlay playsInline className="w-full h-full object-cover" />
        </div>
        <div className="border rounded p-4 bg-white">
          <p className="text-sm text-gray-600 mb-3">This is a demo local preview. Backend/WebRTC signaling to be added later.</p>
          {error && <div className="p-2 text-red-700 bg-red-100 rounded text-sm">{error}</div>}
          <div className="flex items-center gap-2 mt-2">
            <button onClick={toggleMute} className="px-4 py-2 rounded border">{muted ? 'Unmute' : 'Mute'}</button>
            <button onClick={toggleCamera} className="px-4 py-2 rounded border">{cameraOn ? 'Turn Camera Off' : 'Turn Camera On'}</button>
          </div>
        </div>
      </div>
    </div>
  )
}
