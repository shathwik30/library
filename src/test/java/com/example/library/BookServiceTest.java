package com.example.library;

import com.example.library.entity.Book;
import com.example.library.repository.BookRepository;
import com.example.library.service.BookService;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.InjectMocks;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;

import java.util.Arrays;
import java.util.List;
import java.util.Optional;

import static org.mockito.Mockito.*;
import static org.junit.jupiter.api.Assertions.*;

@ExtendWith(MockitoExtension.class)
class BookServiceTest {

    @Mock
    private BookRepository bookRepository;

    @InjectMocks
    private BookService bookService;

    @Test
    void testGetAllBooks_ReturnsBookList() {
        Book b1 = new Book(); b1.setTitle("1984");
        Book b2 = new Book(); b2.setTitle("Animal Farm");
        when(bookRepository.findAll()).thenReturn(Arrays.asList(b1, b2));
        List<Book> books = bookService.getAllBooks();
        assertEquals(2, books.size());
        assertEquals("1984", books.get(0).getTitle());
        verify(bookRepository, times(1)).findAll();
    }

    @Test
    void testSaveBook_ReturnsSavedBook() {
        Book book = new Book();
        book.setTitle("Test Book");
        when(bookRepository.save(book)).thenReturn(book);
        Book saved = bookService.saveBook(book);
        assertNotNull(saved);
        assertEquals("Test Book", saved.getTitle());
        verify(bookRepository, times(1)).save(book);
    }

    @Test
    void testGetBookById_ReturnsBook() {
        Book book = new Book();
        book.setId(1L);
        book.setTitle("1984");
        when(bookRepository.findById(1L)).thenReturn(Optional.of(book));
        Book found = bookService.getBookById(1L);
        assertEquals("1984", found.getTitle());
    }

    @Test
    void testGetBookById_ThrowsException_WhenNotFound() {
        when(bookRepository.findById(99L)).thenReturn(Optional.empty());
        assertThrows(RuntimeException.class, () -> bookService.getBookById(99L));
    }

    @Test
    void testGetBooksByAuthorCountry_ReturnsFilteredList() {
        Book book = new Book(); book.setTitle("1984");
        when(bookRepository.findBooksByAuthorCountry("UK")).thenReturn(List.of(book));
        List<Book> result = bookService.getBooksByAuthorCountry("UK");
        assertEquals(1, result.size());
        assertEquals("1984", result.get(0).getTitle());
    }
}
