package com.example.library.repository;

import com.example.library.entity.Book;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import java.util.List;

public interface BookRepository extends JpaRepository<Book, Long> {

    @Query("SELECT b FROM Book b JOIN b.author a WHERE a.country = :country")
    List<Book> findBooksByAuthorCountry(@Param("country") String country);

    List<Book> findByGenre(String genre);
}
