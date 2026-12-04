export type HealthResponse = {
  status: string
  message: string
}

export async function getHealth(signal?: AbortSignal): Promise<HealthResponse> {
  const response = await fetch('/api/health', { signal })
  if (!response.ok) throw new Error(`Erro da API: ${response.status}`)
  return response.json() as Promise<HealthResponse>
}
