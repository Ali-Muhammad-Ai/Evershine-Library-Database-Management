-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jan 07, 2026 at 08:16 AM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `library_user`
--

-- --------------------------------------------------------

--
-- Table structure for table `books`
--

CREATE TABLE `books` (
  `book_id` int(11) NOT NULL,
  `book_title` varchar(200) DEFAULT NULL,
  `book_author` varchar(100) DEFAULT NULL,
  `book_img` varchar(200) DEFAULT NULL,
  `book_category` varchar(100) DEFAULT NULL,
  `book_description` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `books`
--

INSERT INTO `books` (`book_id`, `book_title`, `book_author`, `book_img`, `book_category`, `book_description`) VALUES
(1, 'The Great Gatsby', 'F. Scott Fitzgerald', 'https://images.unsplash.com/photo-1544947950-fa07a98d237f?q=80&w=1000&auto=format&fit=crop', 'Classic', 'A story of wealth, love, and the American Dream in the roaring twenties.'),
(2, 'A Brief History of Time', 'Stephen Hawking', 'https://images.unsplash.com/photo-1614728263952-84ea256f9679?q=80&w=1000&auto=format&fit=crop', 'Science', 'An exploration of cosmology, black holes, and the origin of the universe.'),
(3, 'The Hobbit', 'J.R.R. Tolkien', 'https://images.unsplash.com/photo-1629992101753-56d196c8aced?q=80&w=1000&auto=format&fit=crop', 'Fantasy', 'The adventure of Bilbo Baggins as he seeks to reclaim a lost treasure from a dragon.'),
(4, 'The Silent Patient', 'Alex Michaelides', 'https://images.unsplash.com/photo-1589998059171-988d887df646?q=80&w=1000&auto=format&fit=crop', 'Thriller', 'A shocking psychological thriller about a woman’s act of violence against her husband.'),
(5, 'Steve Jobs', 'Walter Isaacson', 'https://images.unsplash.com/photo-1531297484001-80022131f5a1?q=80&w=1000&auto=format&fit=crop', 'Biography', 'The exclusive biography of the Apple co-founder based on more than forty interviews.'),
(6, 'Clean Code', 'Robert C. Martin', 'https://images.unsplash.com/photo-1515879218367-8466d910aaa4?q=80&w=1000&auto=format&fit=crop', 'Technology', 'A handbook of agile software craftsmanship for writing better, cleaner code.'),
(7, 'The Alchemist', 'Paulo Coelho', 'https://images.unsplash.com/photo-1512820790803-83ca734da794?q=80&w=1000&auto=format&fit=crop', 'Fiction', 'A mystical story of a shepherd boy following his dreams to find treasure in Egypt.'),
(8, 'Sapiens', 'Yuval Noah Harari', 'https://images.unsplash.com/photo-1447069387593-a5de0862481e?q=80&w=1000&auto=format&fit=crop', 'History', 'A brief history of humankind, from the Stone Age to the modern silicon era.'),
(9, 'The Odyssey', 'Homer', 'https://images.unsplash.com/photo-1543004407-695bdc07a93a?q=80&w=1000&auto=format&fit=crop', 'Classic', 'The ancient Greek epic following Odysseus on his ten-year journey home.'),
(10, 'Harry Potter and the Sorcerer\'s Stone', 'J.K. Rowling', 'https://images.unsplash.com/photo-1544947950-fa07a98d237f?q=80&w=1000&auto=format&fit=crop', 'Fantasy', 'A young boy discovers he is a wizard and begins his education at Hogwarts.'),
(11, 'Rich Dad Poor Dad', 'Robert T. Kiyosaki and Sharon L. Lechter', 'https://covers.openlibrary.org/b/id/15105801-L.jpg', 'Non-fiction', 'Rich Dad Poor Dad: What the Rich Teach Their Kids About Money That the Poor and Middle Class Do Not! is a 1997 book written by Robert T. Kiyosaki and Sharon Lechter. It advocates the importance of financial literacy (financial education), financial independence and building wealth through investing in assets, real estate investing, starting and owning businesses, as well as increasing one&#039;s financial intelligence (financial IQ).'),
(12, 'Atomic Habits', 'James Clear', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcT8gDPgCPNW-0NkGUSEGjEE3AvH1hUcb7ldYHif-QODZQpsAHuopOfDAzHWu3F2bxyQVGbnT1KcAmCvQNuRcdoy6jzLEzeZQCVJUAkMLw&s=10', 'Non-fiction', 'Tiny Changes, Remarkable Results  No matter your goals, Atomic Habits offers a proven framework for improving--every day. James Clear, one of the world&#039;s leading experts on habit formation, reveals practical strategies that will teach you exactly how to form good habits, break bad ones, and master the tiny behaviors that lead to remarkable results.  If you&#039;re having trouble changing your habits, the problem isn&#039;t you. The problem is your system. Bad habits repeat themselves again and again not because you don&#039;t want to change, but because you have the wrong system for change. You do not rise to the level of your goals. You fall to the level of your systems. Here, you&#039;ll get a proven system that can take you to new heights.  Clear is known for his ability to distill complex topics into simple behaviors that can be easily applied to daily life and work. Here, he draws on the most proven ideas from biology, psychology, and neuroscience to create an easy-to-understand guide for making good habits inevitable and bad habits impossible. Along the way, readers will be inspired and entertained with true stories from Olympic gold medalists, award-winning artists, business leaders, life-saving physicians, and star comedians who have used the science of small habits to master their craft and vault to the top of their field.  Learn how to:  make time for new habits (even when life gets crazy); overcome a lack of motivation and willpower; design your environment to make success easier; get back on track when you fall off course; ...and much more.  Atomic Habits will reshape the way you think about progress and success, and give you the tools and strategies you need to transform your habits--whether you are a team looking to win a championship, an organization hoping to redefine an industry, or simply an individual who wishes to quit smoking, lose weight, reduce stress, or achieve any other goal.'),
(13, '48 Laws Of Power', 'Robert Greene', 'https://media.bookcorner.shop/uploads/original/68380b8b2330e1748503435.jpg', 'Non-fiction', 'Amoral, cunning, ruthless, and instructive, this multi-million-copy New York Times bestseller is the definitive manual for anyone interested in gaining, observing, or defending against ultimate control – from the author of The Laws of Human Nature. This is the only authorized paperback edition in the US.  In the book that People magazine proclaimed “beguiling” and “fascinating,” Robert Greene and Joost Elffers have distilled three thousand years of the history of power into 48 essential laws by drawing from the philosophies of Machiavelli, Sun Tzu, and Carl Von Clausewitz and also from the lives of figures ranging from Henry Kissinger to P.T. Barnum.   Some laws teach the need for prudence (“Law 1: Never Outshine the Master”), others teach the value of confidence (“Law 28: Enter Action with Boldness”), and many recommend absolute self-preservation (“Law 15: Crush Your Enemy Totally”). Every law, though, has one thing in common: an interest in total domination. In a bold and arresting two-color package, The 48 Laws of Power is ideal whether your aim is conquest, self-defense, or simply to understand the rules of the game.'),
(14, 'A Tale of Two Cities', 'Charles Dickens', 'https://upload.wikimedia.org/wikipedia/commons/3/3c/Tales_serial.jpg', 'Fiction', 'A Tale of Two Cities is a historical novel published in 1859 by English author Charles Dickens, set in London and Paris before and during the French Revolution. The novel tells the story of the French Doctor Manette, his 18-year-long imprisonment in the Bastille in Paris, and his release to live in London with his daughter Lucie whom he had never met. The story is set against the conditions that led up to the French Revolution and the Reign of Terror.  A Tale of Two Cities, Dickens&#039;s best-known work of historical fiction, is said to be one of the best selling novels of all time.[2][3][4] In 2003, the novel was ranked 63rd on the BBC&#039;s The Big Read poll.[5] The novel has been adapted for film, television, radio, and the stage, and has continued to influence popular culture.'),
(15, 'Project Hail Mary', 'Andy Weir', 'https://images.unsplash.com/photo-1614728263952-84ea256f9679?q=80&w=1000&auto=format&fit=crop', 'Science Fiction', 'A lone astronaut must save the earth from an extinction-level event in this gripping interstellar adventure.'),
(16, 'The Thursday Murder Club', 'Richard Osman', 'https://images.unsplash.com/photo-1587876222916-d45222bc283b?q=80&w=1000&auto=format&fit=crop', 'Thriller', 'Four unlikely friends in a retirement village meet weekly to discuss unsolved crimes; then a real murder happens.'),
(17, 'Educated', 'Tara Westover', 'https://images.unsplash.com/photo-1544716278-ca5e3f4abd8c?q=80&w=1000&auto=format&fit=crop', 'Biography', 'A memoir about a young woman who leaves her survivalist family in the mountains of Idaho to pursue academic excellence.'),
(18, 'The Midnight Library', 'Matt Haig', 'https://images.unsplash.com/photo-1512820790803-83ca734da794?q=80&w=1000&auto=format&fit=crop', 'Fantasy', 'Between life and death there is a library where every book provides a chance to try another life you could have lived.'),
(19, 'Thinking, Fast and Slow', 'Daniel Kahneman', 'https://images.unsplash.com/photo-1456513080510-7bf3a84b82f8?q=80&w=1000&auto=format&fit=crop', 'Science', 'A world-renowned psychologist explains the two systems that drive the way we think: the fast and the slow.'),
(20, 'Dune', 'Frank Herbert', 'https://images.unsplash.com/photo-1506466010722-395aa2bef877?q=80&w=1000&auto=format&fit=crop', 'Science Fiction', 'The epic story of Paul Atreides, whose family accepts the control of the desert planet Arrakis.'),
(21, 'Man\'s Search for Meaning', 'Viktor Frankl', 'https://images.unsplash.com/photo-1516979187457-637abb4f9353?q=80&w=1000&auto=format&fit=crop', 'Non-Fiction', 'A psychiatrist’s memoir of his survival in Nazi concentration camps and his psychotherapeutic method.'),
(22, 'The 7 Habits of Highly Effective People', 'Stephen Covey', 'https://images.unsplash.com/photo-1541963463532-d68292c34b19?q=80&w=1000&auto=format&fit=crop', 'Self-Help', 'A holistic approach to being effective in attaining goals by aligning oneself to \"true north\" principles.'),
(23, 'Circe', 'Madeline Miller', 'https://images.unsplash.com/photo-1476275466078-4007374efbbe?q=80&w=1000&auto=format&fit=crop', 'Fantasy', 'A bold and subversive retelling of the goddess Circe’s story, who is banished to a deserted island.'),
(24, 'The Da Vinci Code', 'Dan Brown', 'https://images.unsplash.com/photo-1589998059171-988d887df646?q=80&w=1000&auto=format&fit=crop', 'Thriller', 'A murder in the Louvre and clues in Leonardo da Vinci paintings lead to a religious mystery.'),
(25, 'Pride and Prejudice', 'Jane Austen', 'https://images.unsplash.com/photo-1544947950-fa07a98d237f?q=80&w=1000&auto=format&fit=crop', 'Classic', 'A sparkling comedy of manners focusing on the spirited Elizabeth Bennet and the wealthy Mr. Darcy.'),
(26, '1984', 'George Orwell', 'https://images.unsplash.com/photo-1516979187457-637abb4f9353?q=80&w=1000&auto=format&fit=crop', 'Fiction', 'A dystopian masterpiece about life under the watchful eye of Big Brother and a totalitarian regime.'),
(27, 'The Selfish Gene', 'Richard Dawkins', 'https://images.unsplash.com/photo-1532012197267-da84d127e765?q=80&w=1000&auto=format&fit=crop', 'Science', 'An influential work on evolutionary theory focusing on the gene-centered view of evolution.'),
(28, 'The Book Thief', 'Markus Zusak', 'https://images.unsplash.com/photo-1512820790803-83ca734da794?q=80&w=1000&auto=format&fit=crop', 'Fiction', 'Narrated by Death, this story follows a young girl living in Nazi Germany who finds solace in books.'),
(29, 'The Martian', 'Andy Weir', 'https://images.unsplash.com/photo-1614728263952-84ea256f9679?q=80&w=1000&auto=format&fit=crop', 'Science Fiction', 'Stranded on Mars, an astronaut must use his ingenuity and scientific knowledge to survive.'),
(30, 'A Game of Thrones', 'George R.R. Martin', 'https://images.unsplash.com/photo-1629992101753-56d196c8aced?q=80&w=1000&auto=format&fit=crop', 'Fantasy', 'Noble families in a fictional continent fight for control of the Iron Throne.'),
(31, 'Gone Girl', 'Gillian Flynn', 'https://images.unsplash.com/photo-1587876222916-d45222bc283b?q=80&w=1000&auto=format&fit=crop', 'Thriller', 'A dark psychological thriller about a marriage gone wrong and a disappearance shrouded in mystery.'),
(32, 'I Am Malala', 'Malala Yousafzai', 'https://images.unsplash.com/photo-1544716278-ca5e3f4abd8c?q=80&w=1000&auto=format&fit=crop', 'Biography', 'The remarkable story of a girl who stood up for education and was shot by the Taliban.'),
(33, 'Brave New World', 'Aldous Huxley', 'https://images.unsplash.com/photo-1531297484001-80022131f5a1?q=80&w=1000&auto=format&fit=crop', 'Fiction', 'A futuristic society where people are genetically engineered and kept happy with drugs and entertainment.'),
(34, 'The Catcher in the Rye', 'J.D. Salinger', 'https://images.unsplash.com/photo-1543004407-695bdc07a93a?q=80&w=1000&auto=format&fit=crop', 'Classic', 'Holden Caulfield’s iconic journey through New York City as he struggles with the phoniness of adulthood.'),
(35, 'Good to Great', 'Jim Collins', 'https://images.unsplash.com/photo-1506466010722-395aa2bef877?q=80&w=1000&auto=format&fit=crop', 'Non-Fiction', 'A management book describing how companies transition from being good companies to great companies.'),
(36, 'The God Delusion', 'Richard Dawkins', 'https://images.unsplash.com/photo-1456513080510-7bf3a84b82f8?q=80&w=1000&auto=format&fit=crop', 'Science', 'An examination of the irrationality of belief in God and the damage religion has inflicted on society.'),
(37, 'Little Women', 'Louisa May Alcott', 'https://images.unsplash.com/photo-1515879218367-8466d910aaa4?q=80&w=1000&auto=format&fit=crop', 'Classic', 'Follows the lives of the four March sisters as they grow from childhood to womanhood in Civil War America.'),
(38, 'Life of Pi', 'Yann Martel', 'https://images.unsplash.com/photo-1541963463532-d68292c34b19?q=80&w=1000&auto=format&fit=crop', 'Fiction', 'A young boy survives a shipwreck and is stranded on a lifeboat in the Pacific with a Bengal tiger.'),
(39, 'To Kill a Mockingbird', 'Harper Lee', 'https://images.unsplash.com/photo-1516979187457-637abb4f9353?q=80&w=1000&auto=format&fit=crop', 'Classic', 'A story of racial injustice and the loss of innocence in a small Southern town during the Depression.'),
(40, 'Moby Dick', 'Herman Melville', 'https://images.unsplash.com/photo-1532012197267-da84d127e765?q=80&w=1000&auto=format&fit=crop', 'Classic', 'Captain Ahab’s obsessive quest to destroy the white whale that crippled him.'),
(41, 'Sherlock Holmes: A Study in Scarlet', 'Arthur Conan Doyle', 'https://images.unsplash.com/photo-1512820790803-83ca734da794?q=80&w=1000&auto=format&fit=crop', 'Thriller', 'The first adventure of the legendary detective Sherlock Holmes and his companion, Dr. Watson.'),
(42, 'The Power of Habit', 'Charles Duhigg', 'https://images.unsplash.com/photo-1589829085413-56de8ae18c73?q=80&w=1000&auto=format&fit=crop', 'Non-Fiction', 'Explores the science behind why habits exist and how they can be changed to improve lives.'),
(43, 'Matilda', 'Roald Dahl', 'https://images.unsplash.com/photo-1544716278-ca5e3f4abd8c?q=80&w=1000&auto=format&fit=crop', 'Childrens', 'The story of an extraordinary girl with a sharp mind and psychic powers who overcomes cruel parents.'),
(44, 'The Midnight Library', 'Matt Haig', 'https://images.unsplash.com/photo-1512820790803-83ca734da794?q=80&w=1000&auto=format&fit=crop', 'Fiction', 'Between life and death there is a library where every book provides a chance to try another life.'),
(45, 'Where the Crawdads Sing', 'Delia Owens', 'https://images.unsplash.com/photo-1509021436665-8f07dbf5bf1d?q=80&w=1000&auto=format&fit=crop', 'Fiction', 'A young girl raised in the marshes of North Carolina becomes a suspect in a local murder.'),
(46, 'The Great Gatsby', 'F. Scott Fitzgerald', 'https://images.unsplash.com/photo-1544947950-fa07a98d237f?q=80&w=1000&auto=format&fit=crop', 'Classic', 'A portrait of the Jazz Age, wealth, and a man’s obsession with a lost love.'),
(47, 'Normal People', 'Sally Rooney', 'https://images.unsplash.com/photo-1491841573634-28140fc7ced7?q=80&w=1000&auto=format&fit=crop', 'Fiction', 'The complex friendship and love between two people as they navigate adulthood.'),
(48, 'Anxious People', 'Fredrik Backman', 'https://images.unsplash.com/photo-1524995997946-a1c2e315a42f?q=80&w=1000&auto=format&fit=crop', 'Fiction', 'A failed bank robber locks himself in an apartment viewing with eight anxious strangers.'),
(49, 'The Seven Husbands of Evelyn Hugo', 'Taylor Jenkins Reid', 'https://images.unsplash.com/photo-1516979187457-637abb4f9353?q=80&w=1000&auto=format&fit=crop', 'Fiction', 'An aging Hollywood icon is finally ready to tell the truth about her glamorous and scandalous life.'),
(50, 'Circe', 'Madeline Miller', 'https://images.unsplash.com/photo-1476275466078-4007374efbbe?q=80&w=1000&auto=format&fit=crop', 'Fantasy', 'The story of the banished witch-goddess Circe as she carves a place for herself in the world of men.'),
(51, 'The Goldfinch', 'Donna Tartt', 'https://images.unsplash.com/photo-1532012197267-da84d127e765?q=80&w=1000&auto=format&fit=crop', 'Fiction', 'A young boy in New York survives an accident that steals his mother and leaves him with a priceless painting.'),
(52, 'Cloud Atlas', 'David Mitchell', 'https://images.unsplash.com/photo-1614728263952-84ea256f9679?q=80&w=1000&auto=format&fit=crop', 'Fiction', 'Six nested stories that span hundreds of years, exploring the interconnectedness of human life.'),
(53, 'American Dirt', 'Jeanine Cummins', 'https://images.unsplash.com/photo-1589829085413-56de8ae18c73?q=80&w=1000&auto=format&fit=crop', 'Fiction', 'A mother and son flee Mexico for the United States after their family is killed by a cartel.'),
(54, 'The Kite Runner', 'Khaled Hosseini', 'https://images.unsplash.com/photo-1526243128144-6255ac99f7ec?q=80&w=1000&auto=format&fit=crop', 'Fiction', 'A story of friendship and redemption set against the backdrop of a changing Afghanistan.'),
(55, 'A Thousand Splendid Suns', 'Khaled Hosseini', 'https://images.unsplash.com/photo-1531297484001-80022131f5a1?q=80&w=1000&auto=format&fit=crop', 'Fiction', 'The lives of two women in Kabul are brought together by war and personal tragedy.'),
(56, 'Shuggie Bain', 'Douglas Stuart', 'https://images.unsplash.com/photo-1544716278-ca5e3f4abd8c?q=80&w=1000&auto=format&fit=crop', 'Fiction', 'A young boy grows up in public housing in 1980s Glasgow with a mother battling addiction.'),
(57, 'The Vanishing Half', 'Brit Bennett', 'https://images.unsplash.com/photo-1515879218367-8466d910aaa4?q=80&w=1000&auto=format&fit=crop', 'Fiction', 'Identical twin sisters choose to live in two very different worlds—one Black and one white.'),
(58, 'Hamnet', 'Maggie O’Farrell', 'https://images.unsplash.com/photo-1543004407-695bdc07a93a?q=80&w=1000&auto=format&fit=crop', 'Fiction', 'A fictionalized account of the life and death of William Shakespeare’s only son.'),
(59, 'The Shadow of the Wind', 'Carlos Ruiz Zafón', 'https://images.unsplash.com/photo-1506466010722-395aa2bef877?q=80&w=1000&auto=format&fit=crop', 'Mystery', 'A boy in post-war Barcelona discovers a mysterious book that changes his life forever.'),
(60, 'Never Let Me Go', 'Kazuo Ishiguro', 'https://images.unsplash.com/photo-1456513080510-7bf3a84b82f8?q=80&w=1000&auto=format&fit=crop', 'Science Fiction', 'Students at an exclusive boarding school slowly learn the dark truth about their existence.'),
(61, 'The Handmaid’s Tale', 'Margaret Atwood', 'https://images.unsplash.com/photo-1589998059171-988d887df646?q=80&w=1000&auto=format&fit=crop', 'Fiction', 'In a near-future totalitarian state, women are stripped of their rights and forced into servitude.'),
(62, 'Beloved', 'Toni Morrison', 'https://images.unsplash.com/photo-1541963463532-d68292c34b19?q=80&w=1000&auto=format&fit=crop', 'Classic', 'A mother is haunted by the ghost of the daughter she killed to save from slavery.'),
(63, 'The Road', 'Cormac McCarthy', 'https://images.unsplash.com/photo-1474366521946-c3d4b507abf2?q=80&w=1000&auto=format&fit=crop', 'Fiction', 'A father and son walk through a post-apocalyptic landscape, struggling to survive.'),
(64, 'Room', 'Emma Donoghue', 'https://images.unsplash.com/photo-1509021436665-8f07dbf5bf1d?q=80&w=1000&auto=format&fit=crop', 'Fiction', 'A five-year-old boy and his mother are held captive in a single room.'),
(65, 'Eleanor Oliphant Is Completely Fine', 'Gail Honeyman', 'https://images.unsplash.com/photo-1512820790803-83ca734da794?q=80&w=1000&auto=format&fit=crop', 'Fiction', 'A socially awkward woman learns that opening her heart can lead to a better life.'),
(66, 'Little Fires Everywhere', 'Celeste Ng', 'https://images.unsplash.com/photo-1532012197267-da84d127e765?q=80&w=1000&auto=format&fit=crop', 'Fiction', 'The arrival of an enigmatic artist upends the lives of a picture-perfect family in Ohio.'),
(67, 'Life After Life', 'Kate Atkinson', 'https://images.unsplash.com/photo-1491841573634-28140fc7ced7?q=80&w=1000&auto=format&fit=crop', 'Fiction', 'A woman lives her life over and over again through the tumultuous events of the 20th century.'),
(68, 'Homegoing', 'Yaa Gyasi', 'https://images.unsplash.com/photo-1516979187457-637abb4f9353?q=80&w=1000&auto=format&fit=crop', 'History', 'A novel tracing three hundred years in Ghana and America through the descendants of two sisters.'),
(69, 'The Girl with the Dragon Tattoo', 'Stieg Larsson', 'https://images.unsplash.com/photo-1589998059171-988d887df646?q=80&w=1000&auto=format&fit=crop', 'Thriller', 'A journalist and a hacker investigate the decades-old disappearance of a wealthy heiress.'),
(70, 'The Girl on the Train', 'Paula Hawkins', 'https://images.unsplash.com/photo-1512820790803-83ca734da794?q=80&w=1000&auto=format&fit=crop', 'Thriller', 'A woman becomes entangled in a missing persons investigation after witnessing something from a train.'),
(71, 'Big Little Lies', 'Liane Moriarty', 'https://images.unsplash.com/photo-1509021436665-8f07dbf5bf1d?q=80&w=1000&auto=format&fit=crop', 'Thriller', 'The perfect lives of three mothers unravel until they are connected by a shocking murder.'),
(72, 'Sharp Objects', 'Gillian Flynn', 'https://images.unsplash.com/photo-1532012197267-da84d127e765?q=80&w=1000&auto=format&fit=crop', 'Thriller', 'A reporter returns to her hometown to cover the murders of two preteen girls.'),
(73, 'Behind Closed Doors', 'B.A. Paris', 'https://images.unsplash.com/photo-1516979187457-637abb4f9353?q=80&w=1000&auto=format&fit=crop', 'Thriller', 'A psychological thriller about a seemingly perfect marriage that hides a terrifying reality.'),
(74, 'The Guest List', 'Lucy Foley', 'https://images.unsplash.com/photo-1476275466078-4007374efbbe?q=80&w=1000&auto=format&fit=crop', 'Thriller', 'A wedding on a remote island turns deadly when a body is discovered during the celebration.'),
(75, 'The Woman in the Window', 'A.J. Finn', 'https://images.unsplash.com/photo-1589829085413-56de8ae18c73?q=80&w=1000&auto=format&fit=crop', 'Thriller', 'An agoraphobic woman believes she has witnessed a crime in the house across the street.'),
(76, 'Verity', 'Colleen Hoover', 'https://images.unsplash.com/photo-1526243128144-6255ac99f7ec?q=80&w=1000&auto=format&fit=crop', 'Thriller', 'A struggling writer finds a hidden manuscript that reveals dark secrets about a famous author.'),
(77, 'The Couple Next Door', 'Shari Lapena', 'https://images.unsplash.com/photo-1531297484001-80022131f5a1?q=80&w=1000&auto=format&fit=crop', 'Thriller', 'A couple returns from a dinner party to find their baby has disappeared from their home.'),
(78, 'No Exit', 'Taylor Adams', 'https://images.unsplash.com/photo-1544716278-ca5e3f4abd8c?q=80&w=1000&auto=format&fit=crop', 'Thriller', 'A college student stranded at a rest stop during a blizzard discovers a kidnapped child.'),
(79, 'Pretty Girls', 'Karin Slaughter', 'https://images.unsplash.com/photo-1515879218367-8466d910aaa4?q=80&w=1000&auto=format&fit=crop', 'Thriller', 'Two sisters investigate the disappearance of their father and the secrets of their family.'),
(80, 'In a Dark, Dark Wood', 'Ruth Ware', 'https://images.unsplash.com/photo-1543004407-695bdc07a93a?q=80&w=1000&auto=format&fit=crop', 'Thriller', 'A bachelorette party in a remote glass house becomes a nightmare when someone is killed.'),
(81, 'The Silent Patient', 'Alex Michaelides', 'https://images.unsplash.com/photo-1506466010722-395aa2bef877?q=80&w=1000&auto=format&fit=crop', 'Thriller', 'A famous painter shoots her husband five times and then never speaks another word.'),
(82, 'The Hunting Party', 'Lucy Foley', 'https://images.unsplash.com/photo-1456513080510-7bf3a84b82f8?q=80&w=1000&auto=format&fit=crop', 'Thriller', 'Friends celebrate New Year’s in the Scottish Highlands, but one of them doesn’t survive.'),
(83, 'Then She Was Gone', 'Lisa Jewell', 'https://images.unsplash.com/photo-1474366521946-c3d4b507abf2?q=80&w=1000&auto=format&fit=crop', 'Thriller', 'Ten years after her daughter vanished, a mother finds new clues about what happened.'),
(84, 'The 7 1/2 Deaths of Evelyn Hardcastle', 'Stuart Turton', 'https://images.unsplash.com/photo-1544947950-fa07a98d237f?q=80&w=1000&auto=format&fit=crop', 'Mystery', 'A man must solve a murder at a masquerade ball while inhabiting different bodies each day.'),
(85, 'Defending Jacob', 'William Landay', 'https://images.unsplash.com/photo-1491841573634-28140fc7ced7?q=80&w=1000&auto=format&fit=crop', 'Thriller', 'An assistant district attorney’s life is shattered when his son is accused of murder.'),
(86, 'The Kind Worth Killing', 'Peter Swanson', 'https://images.unsplash.com/photo-1524995997946-a1c2e315a42f?q=80&w=1000&auto=format&fit=crop', 'Thriller', 'Two strangers meet on a plane and plot to kill their unfaithful spouses.'),
(87, 'Dark Matter', 'Blake Crouch', 'https://images.unsplash.com/photo-1614728263952-84ea256f9679?q=80&w=1000&auto=format&fit=crop', 'Science Fiction', 'A man is kidnapped and wakes up in a parallel universe where his life is completely different.'),
(88, 'Recursion', 'Blake Crouch', 'https://images.unsplash.com/photo-1589829085413-56de8ae18c73?q=80&w=1000&auto=format&fit=crop', 'Science Fiction', 'A detective and a scientist investigate a mysterious phenomenon that rewrites reality.'),
(89, 'The Chalk Man', 'C.J. Tudor', 'https://images.unsplash.com/photo-1526243128144-6255ac99f7ec?q=80&w=1000&auto=format&fit=crop', 'Thriller', 'Childhood secrets resurface when a group of friends receives messages from their past.'),
(90, 'The It Girl', 'Ruth Ware', 'https://images.unsplash.com/photo-1531297484001-80022131f5a1?q=80&w=1000&auto=format&fit=crop', 'Thriller', 'A woman investigates the decade-old murder of her best friend at Oxford University.'),
(91, 'The Paris Apartment', 'Lucy Foley', 'https://images.unsplash.com/photo-1544716278-ca5e3f4abd8c?q=80&w=1000&auto=format&fit=crop', 'Thriller', 'A woman arrives in Paris to find her brother missing from his luxury apartment.'),
(92, 'Local Woman Missing', 'Mary Kubica', 'https://images.unsplash.com/photo-1515879218367-8466d910aaa4?q=80&w=1000&auto=format&fit=crop', 'Thriller', 'The disappearance of three women in a small town leads to a web of secrets and lies.'),
(93, 'The Family Upstairs', 'Lisa Jewell', 'https://images.unsplash.com/photo-1543004407-695bdc07a93a?q=80&w=1000&auto=format&fit=crop', 'Thriller', 'A woman inherits a mansion and discovers the dark history of what happened inside.'),
(94, 'Sapiens: A Brief History of Humankind', 'Yuval Noah Harari', 'https://images.unsplash.com/photo-1543004407-695bdc07a93a?q=80&w=1000&auto=format&fit=crop', 'History', 'A sweeping narrative of human evolution from the Stone Age to the present day.'),
(95, 'Educated', 'Tara Westover', 'https://images.unsplash.com/photo-1544716278-ca5e3f4abd8c?q=80&w=1000&auto=format&fit=crop', 'Biography', 'A memoir about a woman who leaves her survivalist family to pursue an education.'),
(96, 'Becoming', 'Michelle Obama', 'https://images.unsplash.com/photo-1515879218367-8466d910aaa4?q=80&w=1000&auto=format&fit=crop', 'Biography', 'The former First Lady shares her journey from the South Side of Chicago to the White House.'),
(97, 'The Immortal Life of Henrietta Lacks', 'Rebecca Skloot', 'https://images.unsplash.com/photo-1506466010722-395aa2bef877?q=80&w=1000&auto=format&fit=crop', 'Science', 'The story of a woman whose cells were taken without her knowledge and changed medicine.'),
(98, 'Thinking, Fast and Slow', 'Daniel Kahneman', 'https://images.unsplash.com/photo-1456513080510-7bf3a84b82f8?q=80&w=1000&auto=format&fit=crop', 'Science', 'A psychologist explores the two systems that drive the way we think and make choices.'),
(99, 'Quiet: The Power of Introverts', 'Susan Cain', 'https://images.unsplash.com/photo-1474366521946-c3d4b507abf2?q=80&w=1000&auto=format&fit=crop', 'Science', 'An exploration of how society undervalues introverts and the strengths they bring to the world.'),
(100, 'Bad Blood', 'John Carreyrou', 'https://images.unsplash.com/photo-1589829085413-56de8ae18c73?q=80&w=1000&auto=format&fit=crop', 'Non-Fiction', 'The true story of the multi-billion dollar fraud at the Silicon Valley startup Theranos.'),
(101, 'Into the Wild', 'Jon Krakauer', 'https://images.unsplash.com/photo-1509021436665-8f07dbf5bf1d?q=80&w=1000&auto=format&fit=crop', 'Biography', 'The true story of Christopher McCandless, who abandoned his life to live in the Alaskan wilderness.'),
(102, 'The Tipping Point', 'Malcolm Gladwell', 'https://images.unsplash.com/photo-1512820790803-83ca734da794?q=80&w=1000&auto=format&fit=crop', 'Science', 'An exploration of how small changes can lead to large-scale social movements and trends.'),
(103, 'Outliers', 'Malcolm Gladwell', 'https://images.unsplash.com/photo-1532012197267-da84d127e765?q=80&w=1000&auto=format&fit=crop', 'Science', 'An investigation into what makes high-achieving people different from everyone else.'),
(104, 'The Glass Castle', 'Jeannette Walls', 'https://images.unsplash.com/photo-1516979187457-637abb4f9353?q=80&w=1000&auto=format&fit=crop', 'Biography', 'A memoir of growing up in a dysfunctional and poverty-stricken nomadic family.'),
(105, 'Wild', 'Cheryl Strayed', 'https://images.unsplash.com/photo-1476275466078-4007374efbbe?q=80&w=1000&auto=format&fit=crop', 'Biography', 'A woman hikes the Pacific Crest Trail alone to find herself after a personal tragedy.'),
(106, 'A Short History of Nearly Everything', 'Bill Bryson', 'https://images.unsplash.com/photo-1589998059171-988d887df646?q=80&w=1000&auto=format&fit=crop', 'Science', 'A witty and accessible history of the universe, from the Big Bang to the present day.'),
(107, 'The Power of Habit', 'Charles Duhigg', 'https://images.unsplash.com/photo-1541963463532-d68292c34b19?q=80&w=1000&auto=format&fit=crop', 'Science', 'An exploration of how habits are formed and how they can be changed to improve lives.'),
(108, 'Why We Sleep', 'Matthew Walker', 'https://images.unsplash.com/photo-1526243128144-6255ac99f7ec?q=80&w=1000&auto=format&fit=crop', 'Science', 'A scientist explains the importance of sleep and how it affects our health and well-being.'),
(109, 'Grit: The Power of Passion', 'Angela Duckworth', 'https://images.unsplash.com/photo-1531297484001-80022131f5a1?q=80&w=1000&auto=format&fit=crop', 'Science', 'An exploration of why passion and perseverance are more important than talent.'),
(110, 'Atomic Habits', 'James Clear', 'https://images.unsplash.com/photo-1544716278-ca5e3f4abd8c?q=80&w=1000&auto=format&fit=crop', 'Non-Fiction', 'A practical guide on how to build good habits and break bad ones through small changes.'),
(111, 'Man’s Search for Meaning', 'Viktor Frankl', 'https://images.unsplash.com/photo-1515879218367-8466d910aaa4?q=80&w=1000&auto=format&fit=crop', 'Biography', 'A psychiatrist shares his experiences in a concentration camp and his search for meaning.'),
(112, 'The Wright Brothers', 'David McCullough', 'https://images.unsplash.com/photo-1543004407-695bdc07a93a?q=80&w=1000&auto=format&fit=crop', 'Biography', 'The story of the two brothers who changed history by inventing the first airplane.'),
(113, 'Team of Rivals', 'Doris Kearns Goodwin', 'https://images.unsplash.com/photo-1506466010722-395aa2bef877?q=80&w=1000&auto=format&fit=crop', 'History', 'A biography of Abraham Lincoln and his cabinet members who helped him lead during the Civil War.'),
(114, 'I Know Why the Caged Bird Sings', 'Maya Angelou', 'https://images.unsplash.com/photo-1456513080510-7bf3a84b82f8?q=80&w=1000&auto=format&fit=crop', 'Biography', 'A memoir about growing up in the American South and overcoming racial and gender prejudice.'),
(115, 'Just Mercy', 'Bryan Stevenson', 'https://images.unsplash.com/photo-1474366521946-c3d4b507abf2?q=80&w=1000&auto=format&fit=crop', 'Biography', 'A lawyer shares his experiences fighting for justice for the poor and wrongly accused.'),
(116, 'The Devil in the White City', 'Erik Larson', 'https://images.unsplash.com/photo-1589829085413-56de8ae18c73?q=80&w=1000&auto=format&fit=crop', 'History', 'The true story of the 1893 World’s Fair and the serial killer who operated in its shadow.'),
(117, 'Unbroken', 'Laura Hillenbrand', 'https://images.unsplash.com/photo-1509021436665-8f07dbf5bf1d?q=80&w=1000&auto=format&fit=crop', 'Biography', 'The true story of Louis Zamperini, an Olympic runner who survived a plane crash and a POW camp.'),
(118, 'Hidden Figures', 'Margot Lee Shetterly', 'https://images.unsplash.com/photo-1512820790803-83ca734da794?q=80&w=1000&auto=format&fit=crop', 'History', 'The story of the Black women mathematicians who helped NASA win the space race.'),
(119, 'To Kill a Mockingbird', 'Harper Lee', 'https://images.unsplash.com/photo-1512820790803-83ca734da794?q=80&w=1000&auto=format&fit=crop', 'Classic', 'A story of racial injustice and the loss of innocence in a small Alabama town.'),
(120, '1984', 'George Orwell', 'https://images.unsplash.com/photo-1509021436665-8f07dbf5bf1d?q=80&w=1000&auto=format&fit=crop', 'Classic', 'A dystopian masterpiece about a man struggling against a totalitarian government.'),
(121, 'Pride and Prejudice', 'Jane Austen', 'https://images.unsplash.com/photo-1532012197267-da84d127e765?q=80&w=1000&auto=format&fit=crop', 'Classic', 'A comedy of manners about the spirited Elizabeth Bennet and the wealthy Mr. Darcy.'),
(122, 'The Great Gatsby', 'F. Scott Fitzgerald', 'https://images.unsplash.com/photo-1516979187457-637abb4f9353?q=80&w=1000&auto=format&fit=crop', 'Classic', 'A portrait of the American Dream and a man’s obsession with a woman from his past.'),
(123, 'The Catcher in the Rye', 'J.D. Salinger', 'https://images.unsplash.com/photo-1476275466078-4007374efbbe?q=80&w=1000&auto=format&fit=crop', 'Classic', 'Holden Caulfield’s journey through New York City as he struggles with adulthood.'),
(124, 'Animal Farm', 'George Orwell', 'https://images.unsplash.com/photo-1589829085413-56de8ae18c73?q=80&w=1000&auto=format&fit=crop', 'Classic', 'A satirical fable about a group of farm animals who rebel against their human owner.'),
(125, 'Jane Eyre', 'Charlotte Brontë', 'https://images.unsplash.com/photo-1526243128144-6255ac99f7ec?q=80&w=1000&auto=format&fit=crop', 'Classic', 'A woman’s struggle for independence and her love for a man with a dark secret.'),
(126, 'The Hobbit', 'J.R.R. Tolkien', 'https://images.unsplash.com/photo-1531297484001-80022131f5a1?q=80&w=1000&auto=format&fit=crop', 'Classic', 'The adventure of a hobbit who joins a quest to reclaim a lost treasure from a dragon.'),
(127, 'Fahrenheit 451', 'Ray Bradbury', 'https://images.unsplash.com/photo-1544716278-ca5e3f4abd8c?q=80&w=1000&auto=format&fit=crop', 'Classic', 'A story of a future where books are banned and burned by firemen.'),
(128, 'Wuthering Heights', 'Emily Brontë', 'https://images.unsplash.com/photo-1515879218367-8466d910aaa4?q=80&w=1000&auto=format&fit=crop', 'Classic', 'A tale of passion, revenge, and the doomed love between Catherine and Heathcliff.'),
(129, 'The Grapes of Wrath', 'John Steinbeck', 'https://images.unsplash.com/photo-1543004407-695bdc07a93a?q=80&w=1000&auto=format&fit=crop', 'Classic', 'A family of farmers is forced to migrate from Oklahoma to California during the Depression.'),
(130, 'Brave New World', 'Aldous Huxley', 'https://images.unsplash.com/photo-1506466010722-395aa2bef877?q=80&w=1000&auto=format&fit=crop', 'Classic', 'A futuristic society where people are genetically engineered and kept happy with drugs.'),
(131, 'Lord of the Flies', 'William Golding', 'https://images.unsplash.com/photo-1456513080510-7bf3a84b82f8?q=80&w=1000&auto=format&fit=crop', 'Classic', 'A group of boys stranded on an island descend into savagery and chaos.'),
(132, 'Great Expectations', 'Charles Dickens', 'https://images.unsplash.com/photo-1474366521946-c3d4b507abf2?q=80&w=1000&auto=format&fit=crop', 'Classic', 'A young orphan named Pip dreams of becoming a gentleman after a mysterious benefactor appears.'),
(133, 'One Hundred Years of Solitude', 'Gabriel García Márquez', 'https://images.unsplash.com/photo-1589829085413-56de8ae18c73?q=80&w=1000&auto=format&fit=crop', 'Classic', 'A multi-generational story of a family in a fictional Colombian town where the magical is everyday.'),
(134, 'Of Mice and Men', 'John Steinbeck', 'https://images.unsplash.com/photo-1509021436665-8f07dbf5bf1d?q=80&w=1000&auto=format&fit=crop', 'Classic', 'Two farm workers travel together during the Depression, dreaming of owning their own land.'),
(135, 'Slaughterhouse-Five', 'Kurt Vonnegut', 'https://images.unsplash.com/photo-1512820790803-83ca734da794?q=80&w=1000&auto=format&fit=crop', 'Classic', 'A man survives the bombing of Dresden and experiences his life in a non-linear way.'),
(136, 'The Old Man and the Sea', 'Ernest Hemingway', 'https://images.unsplash.com/photo-1532012197267-da84d127e765?q=80&w=1000&auto=format&fit=crop', 'Classic', 'An aging fisherman struggles with a giant marlin far out in the Gulf Stream.'),
(137, 'Lolita', 'Vladimir Nabokov', 'https://images.unsplash.com/photo-1516979187457-637abb4f9353?q=80&w=1000&auto=format&fit=crop', 'Classic', 'A man becomes obsessed with a young girl in this controversial and beautifully written novel.'),
(138, 'A Tale of Two Cities', 'Charles Dickens', 'https://images.unsplash.com/photo-1476275466078-4007374efbbe?q=80&w=1000&auto=format&fit=crop', 'Classic', 'A story of love and sacrifice set during the French Revolution in London and Paris.'),
(139, 'Dracula', 'Bram Stoker', 'https://images.unsplash.com/photo-1589998059171-988d887df646?q=80&w=1000&auto=format&fit=crop', 'Classic', 'A lawyer travels to Transylvania and encounters the legendary vampire Count Dracula.'),
(140, 'Frankenstein', 'Mary Shelley', 'https://images.unsplash.com/photo-1541963463532-d68292c34b19?q=80&w=1000&auto=format&fit=crop', 'Classic', 'A scientist creates a living creature from dead body parts and must deal with the consequences.'),
(141, 'The Picture of Dorian Gray', 'Oscar Wilde', 'https://images.unsplash.com/photo-1526243128144-6255ac99f7ec?q=80&w=1000&auto=format&fit=crop', 'Classic', 'A man sells his soul so his portrait will age while he remains young and beautiful.'),
(142, 'Little Women', 'Louisa May Alcott', 'https://images.unsplash.com/photo-1531297484001-80022131f5a1?q=80&w=1000&auto=format&fit=crop', 'Classic', 'Follows the lives of the four March sisters as they grow from childhood to womanhood.'),
(143, 'The Odyssey', 'Homer', 'https://images.unsplash.com/photo-1544716278-ca5e3f4abd8c?q=80&w=1000&auto=format&fit=crop', 'Classic', 'The epic journey of Odysseus as he tries to return home after the Trojan War.'),
(144, 'The Catcher in the Rye', 'J. D. Salinger and SparkNotes', 'https://covers.openlibrary.org/b/id/14894937-L.jpg', 'Non-fiction', 'Story of Holden Caufield with his idiosyncrasies, penetrating insight, confusion, sensitivity and negativism. Holden, knowing he is to be expelled from school, decides to leave early. He spends three days in New York City and tells the story of what he did and suffered there.');

-- --------------------------------------------------------

--
-- Table structure for table `library_admin`
--

CREATE TABLE `library_admin` (
  `admin_id` int(11) NOT NULL,
  `username` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `library_admin`
--

INSERT INTO `library_admin` (`admin_id`, `username`, `email`, `password`) VALUES
(1, 'Ali Muhammad', 'deadmead8@gmail.com', 'Alimuhammad8'),
(2, 'Asghar', 'asghar890@gmail.com', 'Asghar9012');

-- --------------------------------------------------------

--
-- Table structure for table `members`
--

CREATE TABLE `members` (
  `member_id` int(11) NOT NULL,
  `member_name` varchar(100) DEFAULT NULL,
  `member_phone_no` varchar(20) NOT NULL,
  `member_home_address` text DEFAULT NULL,
  `membership_level` int(11) DEFAULT NULL,
  `member_pin` varchar(20) NOT NULL,
  `books_taken` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `members`
--

INSERT INTO `members` (`member_id`, `member_name`, `member_phone_no`, `member_home_address`, `membership_level`, `member_pin`, `books_taken`) VALUES
(1, 'Ahmed Khan', '03001234567', 'House 12, Street 4, Sector G-11, Islamabad', 3, '582931', 2),
(2, 'Sara Williams', '03219876543', 'Flat 4B, Regency Heights, Karachi', 1, '129485', 0),
(3, 'Muhammad Ali', '03335551212', 'Plot 88, Model Town, Lahore', 2, '882104', 1),
(4, 'Emily Chen', '03124445566', 'Villa 7, Palm Grove, Multan', 1, '443219', 0),
(5, 'Zainab Bibi', '03456667788', 'C-42, Satellite Town, Quetta', 3, '771023', 3),
(6, 'Omar Farooq', '03012223344', 'Street 9, Phase 5, DHA, Peshawar', 2, '339482', 1),
(7, 'Jessica Taylor', '03221112233', 'House 201, Gulberg III, Lahore', 1, '991204', 0),
(8, 'Bilal Sheikh', '03310009988', 'Apartment 15, Navy Housing, Karachi', 3, '556712', 4),
(9, 'Fatima Noor', '03058887766', 'Sector F-7, Street 1, Islamabad', 2, '228491', 1),
(10, 'David Miller', '03157776655', 'Bungalow 55, Cantt Area, Sialkot', 1, '663910', 0),
(11, 'Ali Muhammad', '03302133395', 'Evershine Apartment Block-10 Rashid Minhas Road Gulshan-e-Iqbal', 2, '136740', 0),
(12, 'Asghar', '033321320240', 'Evershine Apartment Block-10 Rashid Minhas Road Gulshan-e-Iqbal', 1, '179440', 0),
(13, 'Haris', '031239128424', 'Evershine Apartment Block-10 Rashid Minhas Road Gulshan-e-Iqbal', 3, '48024', 0),
(15, 'Rehan', '+92 333 0250879', 'Evershine Apartment Block-10 Rashid Minhas Road Gulshan-e-Iqbal', 2, '303578', 0),
(16, 'Rehman', '031239112842914', 'Evershine Apartment Block-10 Rashid Minhas Road Gulshan-e-Iqbal', 3, '969996', 0);

-- --------------------------------------------------------

--
-- Table structure for table `membership_level`
--

CREATE TABLE `membership_level` (
  `membership_id` int(11) NOT NULL,
  `membership_level` varchar(25) DEFAULT NULL,
  `books_allowed_to_take` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `membership_level`
--

INSERT INTO `membership_level` (`membership_id`, `membership_level`, `books_allowed_to_take`) VALUES
(1, 'Silver', 1),
(2, 'Gold', 2),
(3, 'Platinum', 3);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `books`
--
ALTER TABLE `books`
  ADD PRIMARY KEY (`book_id`);

--
-- Indexes for table `library_admin`
--
ALTER TABLE `library_admin`
  ADD PRIMARY KEY (`admin_id`);

--
-- Indexes for table `members`
--
ALTER TABLE `members`
  ADD PRIMARY KEY (`member_id`),
  ADD UNIQUE KEY `member_pin` (`member_pin`),
  ADD KEY `membership_level` (`membership_level`);

--
-- Indexes for table `membership_level`
--
ALTER TABLE `membership_level`
  ADD PRIMARY KEY (`membership_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `books`
--
ALTER TABLE `books`
  MODIFY `book_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=145;

--
-- AUTO_INCREMENT for table `library_admin`
--
ALTER TABLE `library_admin`
  MODIFY `admin_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `members`
--
ALTER TABLE `members`
  MODIFY `member_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT for table `membership_level`
--
ALTER TABLE `membership_level`
  MODIFY `membership_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `members`
--
ALTER TABLE `members`
  ADD CONSTRAINT `members_ibfk_1` FOREIGN KEY (`membership_level`) REFERENCES `membership_level` (`membership_id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
