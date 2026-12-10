<script setup lang="ts">
import creatorsWordmark from "~/assets/images/logo-trans.png"

const title = 'lagamberra — Agencia de contenido y redes sociales'
const description = 'Creamos fotos y vídeos para tu marca, planificamos tus redes y cuidamos de tu comunidad.'
const creatorsUrl = 'https://creators.lagamberra.xyz/'
const clients = [
  { name: 'KioskoBox', url: 'https://kioskobox.com/', instagram: 'https://www.instagram.com/kioskobox/', photo: '/images/clients/kioskobox.jpg' },
  { name: 'Fiesta & Bullshit', url: 'https://www.fiestaybullshit.com/', instagram: 'https://www.instagram.com/fiestaybullst/', photo: '/images/clients/fiesta.jpg' },
  { name: 'La Buena Muerte', url: 'https://www.labuenamuerte.es/', instagram: 'https://www.instagram.com/666.labuenamuerte/', photo: '/images/clients/la-buena-muerte.jpg' },
  { name: 'OD Hotels', url: 'https://www.od-hotels.com/', instagram: 'https://www.instagram.com/odhotels/', photo: '/images/clients/od-hotels.jpg' },
  { name: 'Ryans', url: 'https://www.ryans.es/es/', instagram: 'https://www.instagram.com/ryanshotels/', photo: '/images/clients/ryans.jpg' }
]

const serviceGroups = [
  {
    title: 'Contenido y redes',
    services: [
      {
        title: 'Creación de contenido',
        icon: 'camera',
        detail: 'Del guion al último corte. Ideamos, grabamos y editamos fotos, reels y vídeos que cuentan lo que pasa dentro de tu marca.'
      },
      { title: 'Community management', icon: 'conversation', detail: 'Llevamos el día a día de tus redes: publicamos contenido, respondemos a mensajes y comentarios y atendemos las dudas de tus seguidores con la voz de tu marca.' },
      { title: 'Estrategia de redes', icon: 'strategy', detail: 'Elegimos canales, definimos formatos y preparamos tu calendario editorial. Revisamos los resultados para decidir qué publicar después.' }
    ]
  },
  {
    title: 'Comunidades y experiencias',
    services: [
      {
        title: 'Creación y gestión de comunidades',
        icon: 'community',
        detail: 'Creamos comunidades para marcas. Si la tuya ya existe, organizamos sus encuentros y cuidamos la comunicación con sus miembros.',
        feature: {
          credit: 'Proyecto desarrollado por lagamberra',
          name: 'Slowclub',
          description: 'Nuestra comunidad de pilates y bienestar.',
          logo: '/images/projects/slowclub-logo.webp',
          website: 'https://joinslowclub.com/',
          instagram: { label: '@weareslowclub', href: 'https://www.instagram.com/weareslowclub' }
        }
      },
      {
        title: 'Catering para eventos',
        icon: 'catering',
        detail: 'Preparamos un menú pensado para la ocasión y para quienes se sientan a la mesa.',
        feature: {
          credit: 'Área de lagamberra',
          name: 'Slow Food Experience',
          description: 'Catering para eventos y encuentros.',
          logo: '/images/projects/slowfood-logo.webp',
          instagram: { label: '@slowfoodexperience', href: 'https://www.instagram.com/slowfoodexperience' }
        }
      },
      {
        title: 'Colaboraciones entre marcas y creadores',
        icon: 'collaboration',
        detail: 'Elegimos creadores por su estilo, su audiencia y la historia que tu marca quiere contar.',
        feature: {
          credit: 'Área de lagamberra',
          name: 'lagamberra Creators',
          wordmark: creatorsWordmark,
          description: 'Nuestro equipo de campañas con creadores.',
          website: creatorsUrl + '#marcas',
          websiteLabel: 'Encuentra creadores para tu marca'
        }
      }
    ]
  },
  {
    title: 'Tecnología',
    services: [
      {
        title: 'Diseño y desarrollo de productos digitales',
        icon: 'technology',
        detail: 'Diseñamos y desarrollamos aplicaciones y plataformas digitales a medida. Definimos contigo qué necesita el proyecto, cómo se usará y qué funciones debe incluir.',
        feature: {
          credit: 'Proyecto desarrollado por lagamberra',
          name: 'BZZST',
          description: 'SaaS para comunidades que ya se reúnen en persona. Gestiona encuentros, inscripciones y membresías.',
          logo: '/images/projects/bzzst-logo.svg',
          website: 'https://bzzst.com/'
        }
      },
      {
        title: 'Automatización y optimización de procesos',
        icon: 'automation',
        detail: 'Analizamos tareas y flujos de trabajo para conectar herramientas, automatizar pasos repetitivos y simplificar la operativa diaria.'
      }
    ]
  }
]

useSeoMeta({
  title, description, ogTitle: title, ogDescription: description, ogType: 'website',
  ogUrl: 'https://lagamberra.xyz/', ogImage: 'https://lagamberra.xyz/share-agencia.jpg',
  twitterCard: 'summary_large_image'
})
useHead({
  htmlAttrs: { 'data-type': 'service', 'data-motion': 'on' },
  meta: [{ name: 'page-type', content: 'service' }, { name: 'site-kind', content: 'other' }],
  link: [
    { rel: 'canonical', href: 'https://lagamberra.xyz/' },
    { rel: 'stylesheet', href: '/assets/motion/motion.css' }
  ],
  script: [{ innerHTML: "document.documentElement.classList.add('m-enter');setTimeout(()=>document.documentElement.classList.add('m-enter-done'),700)" }]
})

onMounted(() => {
  for (const url of ['/assets/motion/motion.js', '/assets/moments/moments.js']) {
    void import(/* @vite-ignore */ url)
  }
})
</script>

<template>
  <div class="agency">
    <a class="sr-only focus:not-sr-only focus:fixed focus:left-5 focus:top-4 focus:z-50 focus:rounded-full focus:bg-text focus:px-5 focus:py-3 focus:text-bg" href="#contenido">Saltar al contenido</a>
    <header class="wrap agency-header grid items-center gap-y-2 pt-5 sm:flex sm:min-h-[72px] sm:justify-between sm:gap-6 sm:py-0">
      <a href="/" aria-label="lagamberra, inicio" class="agency-logo-link inline-flex min-h-11 w-36 items-center justify-self-center sm:w-48 sm:justify-self-auto">
        <AgencyLogo class="w-full" />
      </a>
      <nav aria-label="Navegación principal" class="agency-nav flex w-full flex-nowrap items-center justify-between gap-4 pb-3 text-sm sm:w-auto sm:justify-start sm:gap-x-8 sm:pb-0">
        <a href="#servicios" class="inline-flex min-h-11 items-center underline-offset-4 hover:underline"><span class="sm:hidden">Servicios</span><span class="hidden sm:inline">En qué podemos ayudarte</span></a>
        <a href="#clientes" class="inline-flex min-h-11 items-center underline-offset-4 hover:underline">Clientes</a>
      </nav>
    </header>
    <main id="contenido">
      <section id="inicio" class="hero" data-enter aria-labelledby="agency-headline">
        <div class="wrap">
          <div class="hero-text">
            <h1 id="agency-headline" data-enter-whole>Esta es la manera más <em>gamberra</em> de hacer las cosas.</h1>
            <a href="mailto:hola@lagamberra.xyz" class="btn agency-button agency-hero-cta">Cuéntanos tu proyecto</a>
          </div>
        </div>
      </section>
      <section id="servicios" aria-labelledby="servicios-title" class="agency-section">
        <div class="wrap">
          <h2 id="servicios-title">¿En qué podemos ayudarte?</h2>
          <div v-for="group in serviceGroups" :key="group.title" class="service-group">
            <h3>{{ group.title }}</h3>
            <ul class="service-list" :class="{ 'service-list-featured': group.services.every(service => service.feature) }">
              <li v-for="service in group.services" :key="service.title">
                <div class="service-heading">
                  <svg class="service-icon" aria-hidden="true" viewBox="0 0 24 24" fill="none">
                    <template v-if="service.icon === 'camera'">
                      <rect x="3" y="6.5" width="18" height="13" rx="2" stroke="currentColor" stroke-width="1.5" />
                      <path d="m8 6.5 1.2-2h5.6l1.2 2" stroke="currentColor" stroke-width="1.5" stroke-linecap="round" />
                      <circle cx="12" cy="13" r="3.2" stroke="currentColor" stroke-width="1.5" />
                    </template>
                    <template v-else-if="service.icon === 'conversation'">
                      <path d="M4 5.5h16v11H9l-5 3v-14Z" stroke="currentColor" stroke-width="1.5" stroke-linejoin="round" />
                      <path d="M8 10h8M8 13h5" stroke="currentColor" stroke-width="1.5" stroke-linecap="round" />
                    </template>
                    <template v-else-if="service.icon === 'strategy'">
                      <path d="M4 19V5M4 19h16" stroke="currentColor" stroke-width="1.5" stroke-linecap="round" />
                      <path d="m7 15 4-4 3 2 5-6" stroke="currentColor" stroke-width="1.5" stroke-linecap="round" stroke-linejoin="round" />
                    </template>
                    <template v-else-if="service.icon === 'community'">
                      <circle cx="9" cy="8" r="3" stroke="currentColor" stroke-width="1.5" />
                      <path d="M3.5 19v-1a5.5 5.5 0 0 1 11 0v1M16 5.5a3 3 0 0 1 0 5.8M17 14a4.5 4.5 0 0 1 3.5 4.4v.6" stroke="currentColor" stroke-width="1.5" stroke-linecap="round" />
                    </template>
                    <template v-else-if="service.icon === 'catering'">
                      <path d="M4 13h16a8 8 0 0 1-16 0ZM3 10h18" stroke="currentColor" stroke-width="1.5" stroke-linecap="round" stroke-linejoin="round" />
                      <path d="M8 4v3M12 3v4M16 4v3" stroke="currentColor" stroke-width="1.5" stroke-linecap="round" />
                    </template>
                    <template v-else-if="service.icon === 'collaboration'">
                      <circle cx="8" cy="8" r="3" stroke="currentColor" stroke-width="1.5" />
                      <circle cx="17" cy="9" r="2.5" stroke="currentColor" stroke-width="1.5" />
                      <path d="M2.8 19v-1a5.2 5.2 0 0 1 10.4 0v1M14 15.5a4.2 4.2 0 0 1 7.2 3" stroke="currentColor" stroke-width="1.5" stroke-linecap="round" />
                    </template>
                    <template v-else-if="service.icon === 'technology'">
                      <rect x="3" y="4.5" width="18" height="15" rx="2" stroke="currentColor" stroke-width="1.5" />
                      <path d="m8 10 2.5 2-2.5 2M13 14h3" stroke="currentColor" stroke-width="1.5" stroke-linecap="round" stroke-linejoin="round" />
                    </template>
                    <template v-else>
                      <circle cx="12" cy="12" r="3" stroke="currentColor" stroke-width="1.5" />
                      <path d="M19 13.5a7.3 7.3 0 0 0 0-3l1.5-1.2-1.5-2.6-1.8.7a7.5 7.5 0 0 0-2.6-1.5L14.3 4h-3l-.4 1.9a7.5 7.5 0 0 0-2.6 1.5l-1.8-.7L5 9.3l1.5 1.2a7.3 7.3 0 0 0 0 3L5 14.7l1.5 2.6 1.8-.7a7.5 7.5 0 0 0 2.6 1.5l.4 1.9h3l.4-1.9a7.5 7.5 0 0 0 2.6-1.5l1.8.7 1.5-2.6L19 13.5Z" stroke="currentColor" stroke-width="1.3" stroke-linejoin="round" />
                    </template>
                  </svg>
                  <h4>{{ service.title }}</h4>
                </div>
                <div class="service-body">
                  <p>{{ service.detail }}</p>
                  <section v-if="service.feature" class="service-project" :aria-label="service.feature.name">
                    <div class="project-header" :class="{ 'project-header-wordmark': service.feature.wordmark }">
                      <img v-if="service.feature.logo" :src="service.feature.logo" alt="" width="48" height="48" loading="lazy">
                      <div>
                        <span class="project-credit">{{ service.feature.credit }}</span>
                        <h5>
                          <img v-if="service.feature.wordmark" :src="service.feature.wordmark" :alt="service.feature.name" width="410" height="96" loading="lazy">
                          <template v-else>{{ service.feature.name }}</template>
                        </h5>
                      </div>
                    </div>
                    <p>{{ service.feature.description }}</p>
                    <div v-if="service.feature.website || service.feature.instagram" class="service-links project-link">
                      <a v-if="service.feature.website" :href="service.feature.website">
                        <svg aria-hidden="true" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.5">
                          <circle cx="12" cy="12" r="8.5" />
                          <ellipse cx="12" cy="12" rx="3.5" ry="8.5" />
                          <path d="M3.5 12h17" />
                        </svg>
                        {{ service.feature.websiteLabel || ('Conoce ' + service.feature.name) }}
                      </a>
                      <a v-if="service.feature.instagram" :href="service.feature.instagram.href">
                        <svg aria-hidden="true" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.7">
                          <rect x="3.5" y="3.5" width="17" height="17" rx="5" />
                          <circle cx="12" cy="12" r="4" />
                          <circle cx="17.6" cy="6.7" r="1" fill="currentColor" stroke="none" />
                        </svg>
                        {{ service.feature.instagram.label }}
                      </a>
                    </div>
                  </section>
                </div>
              </li>
            </ul>
          </div>
        </div>
      </section>
      <section id="clientes" aria-labelledby="clientes-title" class="agency-section client-section">
        <div class="wrap">
          <h2 id="clientes-title" class="text-4xl font-bold tracking-tight sm:text-5xl">Algunos de nuestros clientes</h2>
          <ul class="client-gallery">
            <li v-for="client in clients" :key="client.url" class="client-card">
              <a :href="client.url" class="card m-zoom client-link" :aria-label="`Visitar la web de ${client.name}`">
                <img :src="client.photo" alt="" width="720" height="540" loading="lazy" decoding="async">
                <span class="client-name">{{ client.name }}</span>
              </a>
              <a :href="client.instagram" class="client-social" :aria-label="`Instagram de ${client.name}`" target="_blank" rel="noopener noreferrer">
                <svg aria-hidden="true" viewBox="0 0 24 24" fill="none">
                  <rect x="3.5" y="3.5" width="17" height="17" rx="5" stroke="currentColor" stroke-width="1.7" />
                  <circle cx="12" cy="12" r="4" stroke="currentColor" stroke-width="1.7" />
                  <circle cx="17.6" cy="6.7" r="1" fill="currentColor" />
                </svg>
              </a>
            </li>
          </ul>
        </div>
      </section>
      <section id="contacto" class="contact-section" data-moment="word-highlight" aria-labelledby="contact-title">
        <div class="wrap">
          <h2 id="contact-title">¿Qué necesitas resolver?</h2>
          <p class="mo-wh__text">Cuéntanos qué te está dando trabajo o qué idea tienes en mente. Buscamos contigo la solución y nos ponemos manos a la obra.</p>
          <a href="mailto:hola@lagamberra.xyz" class="btn agency-button">Hablemos</a>
        </div>
      </section>
    </main>
    <footer class="wrap flex flex-wrap justify-between gap-3 py-8">
      <AgencyLogo loading="lazy" class="w-32 self-center" />
      <a href="mailto:hola@lagamberra.xyz" class="inline-flex min-h-11 items-center hover:underline">hola@lagamberra.xyz</a>
    </footer>
  </div>
</template>

<style scoped>
/* Shared margins keep the type, image grid and contact band on the same axis. */
.agency {
  --bg: #f7f3ed;
  --ink: #181715;
  --accent: #343434;
  --action: #181715;
  --edge: clamp(1.25rem, 5vw, 5rem);
}
.wrap { width: min(calc(100% - 2 * var(--edge)), 80rem); margin-inline: auto; }
.hero {
  position: relative;
  isolation: isolate;
  display: grid;
  align-items: center;
  min-height: calc(100svh - 72px);
  padding-block: clamp(3rem, 8vh, 7rem);
  background-color: #f3efe7;
  overflow: hidden;
}
.hero::before {
  position: absolute;
  z-index: -1;
  inset: -20%;
  background: radial-gradient(ellipse at 68% 48%, rgb(230 210 151 / 24%), transparent 48%);
  content: "";
  pointer-events: none;
  animation: hero-light-drift 18s ease-in-out infinite alternate;
}
@keyframes hero-light-drift {
  from { transform: translate3d(1%, -1%, 0) scale(1); }
  to { transform: translate3d(-2%, 1.5%, 0) scale(1.04); }
}
.hero h1 {
  max-width: 16ch;
  margin-inline: auto;
  font-size: clamp(3rem, 7.4vw, 7.25rem);
  font-weight: 700;
  letter-spacing: -.055em;
  line-height: .98;
  text-wrap: balance;
  text-align: center;
}
.hero h1 em {
  position: relative;
  z-index: 0;
  display: inline-block;
  color: inherit;
  font-style: italic;
  white-space: nowrap;
  transform-origin: 50% 85%;
  animation: hero-word-settle 720ms cubic-bezier(.2, .8, .2, 1) 140ms both, hero-type-breathe 7s ease-in-out 1.4s infinite;
}
@keyframes hero-word-settle {
  from { opacity: .35; transform: translateY(.12em) rotate(-3deg) scale(.94); }
  to { opacity: 1; transform: translateY(0) rotate(0) scale(1); }
}
@keyframes hero-type-breathe {
  0%, 72%, 100% { letter-spacing: -.055em; }
  84% { letter-spacing: -.025em; }
}
.hero h1 em::after {
  position: absolute;
  z-index: -1;
  right: -.04em;
  bottom: .06em;
  left: -.03em;
  height: .17em;
  border-radius: 55% 24% 48% 32%;
  background: #f0d34f;
  content: "";
  opacity: .78;
  transform: rotate(-1.4deg);
  clip-path: inset(0 100% 0 0);
  animation: marker-sweep 850ms cubic-bezier(.22, 1, .36, 1) 480ms both;
}
@keyframes marker-sweep {
  to { clip-path: inset(0); }
}
.hero-text { display: flex; flex-direction: column; align-items: center; gap: clamp(2rem, 6vh, 3.75rem); }
.agency-button { display: inline-flex; min-height: 48px; align-items: center; justify-content: center; padding: .8rem 1.6rem; border-radius: 2rem; background: var(--ink); color: var(--bg); font-weight: 700; }
.agency-hero-cta { position: relative; isolation: isolate; }
.agency-hero-cta::after { position: absolute; z-index: -1; inset: -2px; border: 1.5px solid #d6b92f; border-radius: inherit; content: ""; opacity: 0; pointer-events: none; animation: cta-border-pulse .8s ease-out infinite; }
@keyframes cta-border-pulse {
  0%, 10% { opacity: .72; transform: scale(1); box-shadow: 0 0 0 0 rgb(214 185 47 / 24%); }
  76%, 100% { opacity: 0; transform: scale(1.09); box-shadow: 0 0 0 4px rgb(214 185 47 / 0%); }
}
.agency-section, .contact-section { min-height: 100svh; display: grid; align-content: center; padding-block: clamp(3rem, 6vh, 5rem); }
#servicios { background: #efeae2; }
#servicios h2, #clientes h2 { font-size: clamp(2.3rem, 4.2vw, 4.2rem); line-height: 1; }
.client-gallery { display: grid; grid-template-columns: repeat(6,minmax(0,1fr)); gap: clamp(.5rem, 1vw, 1rem); margin-top: 2rem; }
.client-gallery li { grid-column: span 2; }
.client-gallery li:nth-child(-n+2) { grid-column: span 3; }
.client-card { position: relative; }
.client-link { display: block; position: relative; overflow: hidden; border-radius: 1rem; background: #ebe3d7; }
.client-link img { width: 100%; height: clamp(10rem, 27vh, 18rem); object-fit: cover; }
.client-name { position: absolute; bottom: .75rem; left: .75rem; border-radius: 9999px; background: var(--bg); color: var(--ink); padding: .45rem .8rem; font-weight: bold; }
.client-social { position: absolute; top: .75rem; right: .75rem; display: grid; width: 2.75rem; height: 2.75rem; place-items: center; border: 1px solid rgb(36 35 31 / 12%); border-radius: 50%; background: var(--bg); color: var(--ink); transition: transform 180ms ease, background 180ms ease; }
.client-social svg { width: 1.25rem; height: 1.25rem; }
.client-social:hover { transform: translateY(-2px); background: #fff; }
.client-social:focus-visible { outline: 2px solid currentColor; outline-offset: 3px; }
.contact-section { --bg: #24231f; --ink: #faf6ef; --accent: #fff; background: var(--bg); color: var(--ink); }
.contact-section h2 { font-size: clamp(2.5rem, 6.8vw, 6rem); font-weight: bold; line-height: 1; letter-spacing: -.04em; max-width: 18ch; }
.contact-section .mo-wh__text { max-width: 39ch; margin-block: 1.75rem 2rem; font-size: clamp(1.25rem,2.4vw,2.2rem); line-height: 1.35; }
.contact-section .btn:focus-visible { outline-color: var(--ink); }
@media (max-width: 639px) {
  .hero { min-height: calc(100svh - 129px); }
  .hero h1 { font-size: clamp(2.65rem, 10.8vw, 4.5rem); }
  .client-gallery { grid-template-columns: 1fr; }
  .client-gallery li, .client-gallery li:nth-child(-n+2) { grid-column: auto; }
  .client-link img { height: auto; aspect-ratio: 2 / 1; }
}
.service-group {
  margin-top: clamp(2.75rem, 5vw, 4.5rem);
}
.service-group h3 {
  display: flex;
  align-items: center;
  gap: 1.25rem;
  font-size: 1rem;
  font-weight: 400;
  font-style: italic;
}
.service-list {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(min(100%, 19rem), 1fr));
  gap: 1rem;
  margin-top: 1.25rem;
}
.service-list li {
  min-width: 0;
  display: flex;
  flex-direction: column;
  align-items: flex-start;
  padding: clamp(1.25rem, 2.2vw, 1.75rem);
  border: 1px solid #ded8cf;
  border-radius: 1rem;
  background: #f7f3ed;
  transition: border-color 180ms ease, transform 180ms ease, background-color 180ms ease;
}
.service-list li:hover {
  border-color: #aaa399;
  background-color: #fbf8f2;
  transform: translateY(-2px);
}
.service-heading {
  display: grid;
  grid-template-columns: auto minmax(0, 1fr);
  align-items: start;
  gap: .65rem;
  width: 100%;
  margin-bottom: 1rem;
  font-size: clamp(1.35rem, 2vw, 1.7rem);
}
.service-icon {
  width: 1.2em;
  height: 1.2em;
  padding: .18em;
  border-radius: 50%;
  background: #eae4da;
  color: var(--ink);
}
.service-list h4 {
  margin-bottom: 0;
  font-size: inherit;
  font-weight: 700;
  letter-spacing: -.035em;
  line-height: 1.2;
  text-wrap: balance;
}
.service-list p { max-width: 52ch; color: #58544f; line-height: 1.55; }
.service-body { display: flex; flex: 1; width: 100%; flex-direction: column; }
.service-project {
  display: grid;
  gap: .65rem;
  margin-top: 1.25rem;
  padding: clamp(1rem, 2vw, 1.25rem);
  border-radius: .8rem;
  background: #ede8e0;
}
.project-header {
  display: grid;
  grid-template-columns: 3rem minmax(0, 1fr);
  align-items: center;
  gap: .85rem;
}
.project-header img {
  width: 3rem;
  height: 3rem;
  object-fit: contain;
  border-radius: .45rem;
}
.project-header-wordmark { grid-template-columns: minmax(0, 1fr); }
.project-header-wordmark img { width: min(100%, 10rem); height: auto; margin-top: .4rem; border-radius: 0; }
.project-credit { display: block; font-size: .75rem; color: #58544f; }
.service-project h5 { margin: .15rem 0 0; font-size: 1.25rem; line-height: 1.15; font-weight: 700; }
.service-project p { font-size: .9rem; }
.service-links { display: flex; flex-wrap: wrap; column-gap: 1rem; margin-top: auto; padding-top: 1rem; }
.service-links.project-link { align-items: center; gap: 0 1rem; margin: 0; padding: 0; }
.service-links a { display: inline-flex; align-items: center; gap: .4rem; min-height: 44px; font-size: .9rem; text-decoration: underline; text-decoration-color: #aaa399; text-underline-offset: .25em; }
.service-links svg { width: 1.05rem; height: 1.05rem; flex: none; }
.service-links a:hover { text-decoration-thickness: 2px; }
/* Each row of cards shares the space its longest title and description need. */
@supports (grid-template-rows: subgrid) {
  .service-list-featured > li {
    display: grid;
    grid-row: span 3;
    grid-template-rows: subgrid;
    align-items: stretch;
  }
  .service-list-featured .service-body { display: contents; }
  .service-list-featured .service-heading,
  .service-list-featured .service-project { margin: 0; }
}
.service-list-featured .service-project { grid-template-rows: auto 1fr auto; }
.service-list-featured .project-header { min-height: 3.25rem; }
.service-list-featured .project-header-wordmark img {
  max-height: 2rem;
  width: auto;
  max-width: 100%;
  margin: 0;
}
@media (prefers-reduced-motion: reduce) {
  .service-list li { transition: none; }
  .hero::before { animation: none; }
  .hero h1 em::after {
    clip-path: none;
    animation: none;
  }
  .hero h1 em { animation: none; }
  .agency-hero-cta::after { animation: none; }
}
</style>
