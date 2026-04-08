import { useState } from 'react'
import { figmaImages } from './figmaAssets'
import {
  IconComment,
  IconFilter,
  IconHeartFill,
  IconHeartOutline,
  IconHome,
  IconPlus,
  IconSearch,
  IconStar,
  IconUser,
} from './icons'
import './App.css'

const CATEGORIES = ['All', 'Combos', 'Sliders', 'Classic'] as const

const PRODUCTS: {
  title: string
  rating: string
  image: string
}[] = [
  {
    title: "Cheeseburger Wendy's Burger",
    rating: '4.9',
    image: figmaImages.card1,
  },
  {
    title: 'Hamburger \nVeggie Burger',
    rating: '4.8',
    image: figmaImages.card2,
  },
  {
    title: 'Hamburger \nChicken Burger',
    rating: '4.6',
    image: figmaImages.card3,
  },
  {
    title: 'Hamburger \nFried Chicken Burger',
    rating: '4.5',
    image: figmaImages.card4,
  },
]

function App() {
  const [activeCat, setActiveCat] = useState<string>('All')

  return (
    <div className="shell">
      <div className="phone" role="application" aria-label="Foodgo home">
        <header className="top">
          <div className="top__row">
            <h1 className="logo">Foodgo</h1>
            <button type="button" className="avatar-btn" aria-label="Perfil">
              <img src={figmaImages.avatar} alt="" className="avatar-btn__img" width={60} height={60} />
            </button>
          </div>
          <p className="tagline">Order your favourite food!</p>
        </header>

        <section className="search-row" aria-label="Buscar">
          <div className="search-field">
            <IconSearch className="search-field__icon" />
            <span className="search-field__placeholder">Search</span>
          </div>
          <button type="button" className="filter-btn" aria-label="Filtros">
            <IconFilter className="filter-btn__icon" />
          </button>
        </section>

        <div className="hero-strip" aria-hidden>
          <img src={figmaImages.heroDecor} alt="" className="hero-strip__img" />
          <div className="hero-strip__glow" />
        </div>

        <section className="chips" aria-label="Categorías">
          <div className="chips__scroll">
            {CATEGORIES.map((c) => (
              <button
                key={c}
                type="button"
                className={`chip ${activeCat === c ? 'chip--active' : ''}`}
                onClick={() => setActiveCat(c)}
              >
                {c}
              </button>
            ))}
          </div>
        </section>

        <section className="grid" aria-label="Platos populares">
          {PRODUCTS.map((p, i) => (
            <article key={i} className="food-card">
              <button type="button" className="food-card__fav" aria-label="Favorito">
                <IconHeartOutline className="food-card__fav-icon" />
              </button>
              <div className="food-card__img-wrap">
                <img src={p.image} alt="" className="food-card__img" />
              </div>
              <h2 className="food-card__title">{p.title}</h2>
              <div className="food-card__rating">
                <IconStar className="food-card__star" />
                <span className="food-card__score">{p.rating}</span>
              </div>
            </article>
          ))}
        </section>

        <div className="bottom-spacer" />

        <nav className="tabbar" aria-label="Navegación principal">
          <div className="tabbar__fab-wrap">
            <button type="button" className="tabbar__fab" aria-label="Añadir">
              <IconPlus className="tabbar__fab-icon" />
            </button>
          </div>
          <div className="tabbar__inner">
            <button type="button" className="tabbar__item tabbar__item--active" aria-current="page">
              <IconHome className="tabbar__ico" />
            </button>
            <button type="button" className="tabbar__item">
              <IconUser className="tabbar__ico" />
            </button>
            <span className="tabbar__spacer" aria-hidden />
            <button type="button" className="tabbar__item">
              <IconComment className="tabbar__ico" />
            </button>
            <button type="button" className="tabbar__item">
              <IconHeartFill className="tabbar__ico" />
            </button>
          </div>
        </nav>
      </div>
    </div>
  )
}

export default App
