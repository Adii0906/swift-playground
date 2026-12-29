import Foundation

struct Movie {
    let title: String
    let genre: String
    let year: Int
    let rating: Double
}

let movies = [
    Movie(title: "The Final Question", genre: "Science Fiction", year: 2024, rating: 8.4),
    Movie(title: "Ocean Lights", genre: "Adventure", year: 2022, rating: 7.8),
    Movie(title: "The Hidden Room", genre: "Mystery", year: 2023, rating: 8.1),
    Movie(title: "Summer Road", genre: "Adventure", year: 2021, rating: 7.2),
    Movie(title: "Time Traveller", genre: "Science Fiction", year: 2025, rating: 9.0)
]

let adventureMovies = movies.filter { $0.genre == "Adventure" }
print("Adventure movies:")
for movie in adventureMovies {
    print("- \(movie.title)")
}

let highlyRatedMovies = movies.filter { $0.rating >= 8.0 }
print("\nMovies rated 8 or higher:")
for movie in highlyRatedMovies {
    print("- \(movie.title): \(movie.rating)")
}

let sortedByRating = movies.sorted { $0.rating > $1.rating }
print("\nMovies sorted by rating:")
for movie in sortedByRating {
    print("- \(movie.title): \(movie.rating)")
}

if let newestMovie = movies.max(by: { $0.year < $1.year }) {
    print("\nNewest movie: \(newestMovie.title)")
}
