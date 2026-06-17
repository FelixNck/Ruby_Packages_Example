import { useQuery } from '@apollo/client'
import { Link } from 'react-router-dom'
import RUBY_CLASSES_QUERY from './hooks/RubyClassListQuery'
import { GetRubyClassesData } from './interfaces/GetRubyClassesDataInterface'

function RubyClassesListPage() {
  const { loading, error, data } = useQuery<GetRubyClassesData>(RUBY_CLASSES_QUERY)

  if (loading) return <p className="text-gray-300">Lade...</p>
  if (error) return <p className="text-red-400">Fehler: {error.message}</p>

  return (
    <div className="space-y-6">
      {data?.rubyClasses.map(rubyClass => {
        const isClass = rubyClass.rubyClassType === 'class'
        const typeBadgeClass = isClass ? 'bg-blue-500/10 text-blue-400' : 'bg-green-500/10 text-green-400'

        return (
          <div
            key={rubyClass.name}
            className="mx-8 bg-gray-800 rounded-xl shadow-lg ring-1 ring-white/10 overflow-hidden transition-all duration-300 hover:shadow-2xl hover:shadow-rose-500/50 hover:ring-rose-500/50"
          >
            <div className="p-6">
              <header className="flex items-start justify-between mb-4">
                <div>
                  <h2 className="text-2xl font-bold text-white mb-1">
                    <Link
                      to={`/classes/${encodeURIComponent(rubyClass.name)}`}
                      className="hover:underline hover:text-rose-400 transition-colors"
                    >
                      {rubyClass.name}
                    </Link>
                  </h2>
                  <span className={`inline-block px-2 py-0.5 text-xs font-semibold rounded-full ${typeBadgeClass}`}>
                    {rubyClass.rubyClassType}
                  </span>
                </div>
              </header>

              <p className="text-sm text-gray-400 mb-4">
                <a
                  href={rubyClass.url}
                  target="_blank"
                  rel="noopener noreferrer"
                  className="text-sm text-gray-400 hover:text-blue-400 hover:underline flex items-center gap-1 group transition-colors"
                >
                  Dokumentation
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
              </p>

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
      })}
    </div>
  )
}

export default RubyClassesListPage
