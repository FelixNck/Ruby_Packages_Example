import { useQuery } from '@apollo/client'
import { Link } from 'react-router-dom'
import RubyMethodListQuery from './hooks/RubyMethodListQuery'
import { GetRubyMethodsData } from './interfaces/GetRubyMethodDataInterface'

function RubyClassesListPage() {
  const { loading, error, data } = useQuery<GetRubyMethodsData>(RubyMethodListQuery)

  if (loading) return <p className="text-gray-300">Lade...</p>
  if (error) return <p className="text-red-400">Fehler: {error.message}</p>

  return (
    <div className="space-y-6">
      {data?.rubyMethods.map(rubyMethod => {
        const isInstance = rubyMethod.rubyMethodType === 'instance'
        const typeBadgeClass = isInstance ? 'bg-rose-500/10 text-rose-400' : 'bg-cyan-500/10 text-cyan-400'

        return (
          <div
            key={`${rubyMethod.rubyClassDataStruct.name}-${rubyMethod.identifier}`}
            className="bg-gray-800 rounded-xl shadow-lg ring-1 ring-white/10 overflow-hidden transition-all duration-300 hover:shadow-2xl hover:shadow-2xl hover:shadow-rose-500/50 hover:ring-rose-500/50"
          >
            <div className="p-6">
              <h2 className="text-2xl font-bold text-white mb-1">
                <Link
                  to={`/${encodeURIComponent(rubyMethod.rubyClassDataStruct.name)}/${encodeURIComponent(rubyMethod.identifier)}`}
                  className="hover:underline hover:text-rose-400 transition-colors"
                >
                  {rubyMethod.name}
                </Link>
              </h2>

              <div className="mb-4">
                <span className={`inline-block px-2 py-0.5 text-xs font-semibold rounded-full ${typeBadgeClass}`}>
                  {rubyMethod.rubyMethodType}
                </span>
              </div>

              <p className="text-sm text-gray-400 mb-1">
                <span className="text-gray-500">Klasse:</span>{' '}
                <a
                  href={rubyMethod.rubyClassDataStruct.name}
                  target="_blank"
                  rel="noopener noreferrer"
                  className="text-blue-400 hover:text-blue-300 underline"
                >
                  {rubyMethod.rubyClassDataStruct.name}
                </a>{' '}
                ({rubyMethod.rubyClassDataStruct.rubyClassType})
              </p>

              <p className="text-sm text-gray-400 mb-1">
                <span className="text-gray-500">URL:</span>{' '}
                <a
                  href={rubyMethod.url}
                  target="_blank"
                  rel="noopener noreferrer"
                  className="text-blue-400 hover:text-blue-300 underline"
                >
                  {rubyMethod.url}
                </a>
              </p>

              <p className="text-sm text-gray-400 mb-4">
                <span className="text-gray-500">Beschreibung:</span> {rubyMethod.description}
              </p>

              <div className="mb-4">
                <p className="text-sm font-semibold text-gray-300 mb-1">Beispielaufrufe:</p>
                <ul className="list-disc list-inside text-gray-400">
                  {rubyMethod.callExamples.length > 0 ? (
                    rubyMethod.callExamples.map((example, index) => (
                      <li key={index} className="ml-2">
                        {example}
                      </li>
                    ))
                  ) : (
                    <li className="ml-2 italic text-gray-500">Keine Beispiele vorhanden.</li>
                  )}
                </ul>
              </div>

              <div>
                <p className="text-sm font-semibold text-gray-300 mb-1">Aliase:</p>
                <ul className="list-disc list-inside text-gray-400">
                  {rubyMethod.aliases.length > 0 ? (
                    rubyMethod.aliases.map((aliasName, index) => (
                      <li key={index} className="ml-2">
                        {aliasName}
                      </li>
                    ))
                  ) : (
                    <li className="ml-2 italic text-gray-500">Keine Aliase vorhanden.</li>
                  )}
                </ul>
              </div>
            </div>
          </div>
        )
      })}
    </div>
  )
}

export default RubyClassesListPage
