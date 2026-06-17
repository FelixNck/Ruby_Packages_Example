import { useQuery } from '@apollo/client'
import { Link, useParams } from 'react-router-dom'
import RUBY_CLASS_DETAIL_QUERY from './hooks/RubyClassDetailQuery'
import { GetRubyClassDetailData } from './interfaces/GetRubyClassDetailDataInterface'

function RubyClassDetailPage() {
  const { name } = useParams()
  const { loading, error, data } = useQuery<GetRubyClassDetailData>(RUBY_CLASS_DETAIL_QUERY, {
    variables: { name },
    skip: !name
  })

  if (loading) return <p className="text-gray-300">Lade...</p>
  if (error) return <p className="text-red-400">Fehler: {error.message}</p>
  if (!data?.rubyClass) return <p className="text-gray-400">Keine Klasse mit dem Namen "{name}" gefunden.</p>

  const rubyClass = data.rubyClass

  const isClass = rubyClass.rubyClassType === 'Klasse'
  const badgeClass = isClass ? 'bg-blue-500/10 text-blue-400' : 'bg-green-500/10 text-green-400'

  return (
    <div className="animate-fade-in">
      <Link
        to={`/classes`}
        className="flex items-center gap-2 text-sm text-gray-400 hover:text-white transition-colors mb-8 group"
      >
        <svg
          xmlns="http://www.w3.org/2000/svg"
          className="h-5 w-5 transition-transform group-hover:-translate-x-1"
          fill="none"
          viewBox="0 0 24 24"
          stroke="currentColor"
        >
          <path strokeLinecap="round" strokeLinejoin="round" strokeWidth={2} d="M10 19l-7-7m0 0l7-7m-7 7h18" />
        </svg>
        Zurück zur Übersicht
      </Link>
      <div className="bg-gray-800/50 rounded-xl p-8 ring-1 ring-white/10">
        <header className="mb-6 pb-6 border-b border-white/10">
          <h1 className="text-4xl font-bold text-white">{rubyClass.name}</h1>
          <div className="flex items-center justify-between mt-2">
            <span className={`inline-block px-3 py-1 text-xs font-semibold rounded-full ${badgeClass}`}>
              {rubyClass.rubyClassType}
            </span>
            <a
              href={rubyClass.url}
              target="_blank"
              rel="noopener noreferrer"
              className="text-sm text-gray-400 hover:text-blue-400 hover:underline flex items-center gap-1 group transition-colors"
            >
              Zur Dokumentation
              <svg
                xmlns="http://www.w3.org/2000/svg"
                className="h-4 w-4 transition-transform group-hover:translate-x-1"
                fill="none"
                viewBox="0 0 24 24"
                stroke="currentColor"
              >
                <path strokeLinecap="round" strokeLinejoin="round" strokeWidth={2} d="M17 8l4 4m0 0l-4 4m4-4H3" />
              </svg>
            </a>
          </div>
        </header>

        <div className="flex-grow bg-black/20 px-6 py-4">
          <h3 className="text-sm font-semibold uppercase tracking-wider text-gray-400 mb-3">Methoden</h3>
          {rubyClass.rubyMethods.length > 0 ? (
            <div className="flex flex-wrap gap-2">
              {rubyClass.rubyMethods.map(method => {
                const isInstance = method.rubyMethodType === 'instance'
                return (
                  <Link
                    key={method.identifier}
                    to={`/${encodeURIComponent(rubyClass.name)}/${encodeURIComponent(method.identifier)}`}
                    className="flex items-center bg-gray-700/50 rounded-full px-3 py-1 text-sm font-mono hover:bg-gray-600 transition-colors"
                  >
                    <span className={`mr-2 font-semibold ${isInstance ? 'text-rose-400' : 'text-cyan-400'}`}>
                      {isInstance ? '#' : '::'}
                    </span>
                    <span className="text-gray-300">{method.name}</span>
                  </Link>
                )
              })}
            </div>
          ) : (
            <p className="text-sm text-gray-500 italic">Keine Methoden vorhanden.</p>
          )}
        </div>
      </div>
    </div>
  )
}

export default RubyClassDetailPage
