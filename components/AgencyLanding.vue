<script setup lang="ts">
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
        detail: 'Del guion al último corte. Ideamos, grabamos y editamos fotos, reels y vídeos que cuentan lo que pasa dentro de tu marca.'
      },
      { title: 'Community management', detail: 'Publicamos, respondemos y escuchamos. Cuidamos las conversaciones con tu comunidad con el mismo tono que usarías tú.' },
      { title: 'Estrategia de redes', detail: 'Elegimos canales, definimos formatos y preparamos tu calendario editorial. Revisamos los resultados para decidir qué publicar después.' }
    ]
  },
  {
    title: 'Comunidades y experiencias',
    services: [
      {
        title: 'Creación y gestión de comunidades',
        detail: 'Creamos comunidades alrededor de intereses compartidos y cuidamos de quienes las forman. Así nació Slowclub, la comunidad de wellness que creamos desde lagamberra.',
        links: [
          { label: 'Conoce Slowclub', href: 'https://joinslowclub.com/', icon: 'web' },
          { label: '@weareslowclub', href: 'https://www.instagram.com/weareslowclub', icon: 'instagram' }
        ]
      },
      {
        title: 'Catering para eventos',
        detail: 'De la comida se encarga Slow Food Experience, nuestro servicio de catering. Preparamos un menú pensado para la ocasión y para quienes se sientan a la mesa.',
        links: [{ label: '@slowfoodexperience', href: 'https://www.instagram.com/slowfoodexperience', icon: 'instagram' }]
      },
      {
        title: 'Colaboraciones entre marcas y creadores',
        detail: 'Encontramos a los creadores que mejor encajan con tu marca por su estilo, su comunidad y la historia que quieres contar.',
        links: [{ label: 'Encuentra creadores para tu marca', href: creatorsUrl + '#marcas', icon: 'creators' }]
      }
    ]
  },
  {
    title: 'Tecnología',
    services: [
      {
        title: 'Creación de proyectos tecnológicos',
        detail: 'Diseñamos y desarrollamos productos digitales. Un ejemplo es BZZST, una plataforma para gestionar los eventos, miembros y membresías de tu comunidad.',
        links: [{ label: 'Conoce BZZST', href: 'https://bzzst.com/', icon: 'web' }]
      },
      {
        title: 'Automatización y optimización de procesos',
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
            <ul class="service-list">
              <li v-for="service in group.services" :key="service.title">
                <h4>{{ service.title }}</h4>
                <div>
                  <p>{{ service.detail }}</p>
                  <div v-if="service.links" class="service-links">
                    <a v-for="link in service.links" :key="link.href" :href="link.href">
                      <svg v-if="link.icon === 'instagram'" aria-hidden="true" viewBox="0 0 24 24" fill="none">
                        <rect x="3.5" y="3.5" width="17" height="17" rx="5" stroke="currentColor" stroke-width="1.7" />
                        <circle cx="12" cy="12" r="4" stroke="currentColor" stroke-width="1.7" />
                        <circle cx="17.6" cy="6.7" r="1" fill="currentColor" />
                      </svg>
                      <svg v-else-if="link.icon === 'web'" aria-hidden="true" viewBox="0 0 24 24" fill="none">
                        <circle cx="12" cy="12" r="8.5" stroke="currentColor" stroke-width="1.7" />
                        <path d="M3.8 12h16.4M12 3.5c2.3 2.3 3.4 5.1 3.4 8.5s-1.1 6.2-3.4 8.5C9.7 18.2 8.6 15.4 8.6 12s1.1-6.2 3.4-8.5Z" stroke="currentColor" stroke-width="1.5" />
                      </svg>
                      <svg v-else aria-hidden="true" viewBox="0 0 24 24" fill="none">
                        <circle cx="9" cy="8" r="3.2" stroke="currentColor" stroke-width="1.7" />
                        <path d="M3.5 19v-1.2a5.5 5.5 0 0 1 11 0V19h-11ZM16 5.2a3.2 3.2 0 0 1 0 6.2M17 14a4.8 4.8 0 0 1 3.5 4.6v.4H18" stroke="currentColor" stroke-width="1.7" stroke-linecap="round" stroke-linejoin="round" />
                      </svg>
                      <span>{{ link.label }}</span>
                    </a>
                  </div>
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
.service-list h4 {
  max-width: 22ch;
  margin-bottom: .65rem;
  font-size: clamp(1.35rem, 2vw, 1.9rem);
  font-weight: 700;
  letter-spacing: -.035em;
  line-height: 1.15;
  text-wrap: balance;
}
.service-list p { max-width: 52ch; color: #58544f; line-height: 1.55; }
.service-list li > div { display: flex; flex: 1; flex-direction: column; align-items: flex-start; }
.service-links { display: flex; flex-wrap: wrap; column-gap: .75rem; margin-top: auto; padding-top: .5rem; }
.service-links a { display: inline-flex; align-items: center; gap: .45rem; min-height: 44px; text-decoration: underline; text-underline-offset: .24em; }
.service-links svg { width: 1.05rem; height: 1.05rem; flex: none; }
.service-links a:hover { text-decoration-thickness: 2px; }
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
