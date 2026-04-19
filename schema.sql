-- Blog posts table
CREATE TABLE IF NOT EXISTS posts (
  id TEXT PRIMARY KEY,
  title TEXT NOT NULL,
  slug TEXT UNIQUE NOT NULL,
  content TEXT NOT NULL,
  excerpt TEXT NOT NULL,
  category TEXT NOT NULL,
  date TEXT NOT NULL,
  read_time TEXT NOT NULL,
  published INTEGER DEFAULT 1,
  created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
  updated_at DATETIME DEFAULT CURRENT_TIMESTAMP
);

-- Insert default posts
INSERT INTO posts (id, title, slug, content, excerpt, category, date, read_time, published) VALUES
('1', 'Building My First Machine Learning Model', 'first-ml-model', 'My journey into ML started with a simple crop disease classifier. Here''s what I learned along the way.

When I first started exploring machine learning, I was overwhelmed by the sheer amount of concepts and tools available. TensorFlow, PyTorch, scikit-learn - where do you even begin?

I decided to start with a practical project: building a crop disease classifier. This project taught me:

1. **Data is everything** - Collecting and preprocessing images was 80% of the work
2. **Start simple** - I began with a basic CNN before trying complex architectures
3. **Iterate quickly** - Rapid experimentation helped me understand what works

The model eventually achieved 92% accuracy on our test set, and more importantly, I gained a deep understanding of the ML pipeline from data collection to deployment.', 'My journey into ML started with a simple crop disease classifier.', 'Machine Learning', '2024-12-15', '5 min read', 1),

('2', 'Why I Switched from Vanilla JS to React', 'vanilla-to-react', 'The component-based architecture changed how I think about building web applications.

For the longest time, I was a purist. "Why do I need a framework when JavaScript can do everything?" I would ask. Then I started building increasingly complex applications.

**The Breaking Point**

Managing state across multiple files became a nightmare. My code was littered with document.querySelector calls and event listeners that I couldn''t track anymore.

**The React Revelation**

React''s component-based architecture was a game-changer:

- **Reusable components**: Write once, use everywhere
- **State management**: Clear patterns for handling data
- **Virtual DOM**: Efficient updates without manual DOM manipulation
- **Ecosystem**: Access to thousands of well-tested libraries

The learning curve was steep at first, but now I can''t imagine going back.', 'The component-based architecture changed how I think about building web applications.', 'Web Development', '2024-11-28', '4 min read', 1),

('3', 'Lessons from My First Hackathon Win', 'first-hackathon', 'Participating in hackathons taught me more about collaboration and rapid prototyping than any course.

Walking into my first hackathon, I was terrified. Surrounded by senior students and experienced developers, I felt completely out of my depth.

**What I Learned:**

1. **Team dynamics matter more than technical skills** - A good team with average skills beats a dysfunctional team of experts every time.

2. **Ship fast, iterate later** - We won not because our solution was perfect, but because it worked and we could demo it effectively.

3. **Presentation is half the battle** - A mediocre project with a great pitch often beats a great project with a poor presentation.

4. **Sleep is underrated** - Pulling an all-nighter sounds heroic but usually leads to worse outcomes.

Since then, I''ve participated in multiple hackathons and even won a few. Each one taught me something new about building under pressure.', 'Participating in hackathons taught me more about collaboration and rapid prototyping than any course.', 'Career', '2024-10-20', '6 min read', 1);
