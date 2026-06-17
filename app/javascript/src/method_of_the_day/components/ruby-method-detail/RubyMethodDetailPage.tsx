import { useQuery } from '@apollo/client'
import { Link, useParams } from 'react-router-dom'
import { RUBY_METHOD_DETAIL_QUERY } from './hooks/RubyMethodDetailQuery'
import { GetRubyMethodData } from './interfaces/GetRubyMethodDetailInterface'

function RubyMethodDetailPage() {
  const { rubyClass, identifier } = useParams<{ rubyClass: string; identifier: string }>()

  const { loading, error, data } = useQuery<GetRubyMethodData>(RUBY_METHOD_DETAIL_QUERY, {
    variables: { identifier, rubyClass },
    skip: !identifier || !rubyClass
  })

  const DetailSection: React.FC<{ title: string; children: React.ReactNode }> = ({ title, children }) => (
    <div className="mb-8">
      <h3 className="text-sm font-semibold uppercase tracking-wider text-gray-400 mb-3">{title}</h3>
      <div className="text-gray-300 leading-relaxed text-base">{children}</div>
    </div>
  )

  if (loading) return <p className="text-gray-300">Lade...</p>
  if (error) return <p className="text-red-400">Fehler: {error.message}</p>
  if (!data?.rubyMethod)
    return <p className="text-gray-400">Keine Methode mit dem Identifier "{identifier}" gefunden.</p>

  const rubyMethod = data.rubyMethod
  const isInstance = rubyMethod.rubyMethodType === 'instance'
  const typeBadgeClass = isInstance ? 'bg-rose-500/10 text-rose-400' : 'bg-cyan-500/10 text-cyan-400'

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
          <h2 className="text-4xl font-bold text-white font-mono">
            {`${rubyMethod.rubyClassDataStruct.name}${isInstance ? '#' : '::'}${rubyMethod.name.replace('#', '').replace('::', '')}`}
          </h2>
          <div className="flex items-center justify-between mt-2">
            <span className={`inline-block px-3 py-1 text-xs font-semibold rounded-full ${typeBadgeClass}`}>
              {isInstance ? 'Instanz-Methode' : 'Klassenmethode'}
            </span>
            <a
              href={rubyMethod.rubyClassDataStruct.url}
              target="_blank"
              rel="noopener noreferrer"
              className="text-sm text-gray-400 hover:text-blue-400 hover:underline flex items-center gap-1 group transition-colors"
            >
              Zur {rubyMethod.rubyClassDataStruct.name} Dokumentation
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

        <DetailSection title="Beschreibung">
          <div
            className="prose prose-invert prose-sm max-w-none"
            dangerouslySetInnerHTML={{ __html: rubyMethod.description }}
          />
        </DetailSection>

        {rubyMethod.detailHtml && (
          <DetailSection title="Details">
            <div
              className="prose prose-invert prose-sm max-w-none"
              dangerouslySetInnerHTML={{ __html: rubyMethod.detailHtml }}
            />
          </DetailSection>
        )}

        <DetailSection title="Beispielaufrufe">
          {rubyMethod.callExamples.length > 0 ? (
            rubyMethod.callExamples.map((example, index) => (
              <pre
                key={index}
                className="bg-black/50 p-4 rounded-lg font-mono text-sm text-emerald-300 overflow-x-auto mb-2"
              >
                <code>{example}</code>
              </pre>
            ))
          ) : (
            <p className="italic text-gray-500">Keine Beispiele vorhanden.</p>
          )}
        </DetailSection>

        <DetailSection title="Aliase">
          {rubyMethod.aliases.length > 0 ? (
            <div className="flex flex-wrap gap-2">
              {rubyMethod.aliases.map(alias => (
                <span key={alias} className="bg-gray-700/80 rounded-md px-3 py-1 text-sm font-mono text-gray-300">
                  {alias}
                </span>
              ))}
            </div>
          ) : (
            <p className="italic text-gray-500">Keine Aliase vorhanden.</p>
          )}
        </DetailSection>
      </div>
    </div>
  )
}

export default RubyMethodDetailPage
