export async function GET() {
  const res = await fetch('http://backend:8080/ping')
  const text = await res.text()
  return new Response(text)
}