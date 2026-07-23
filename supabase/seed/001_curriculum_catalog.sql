-- Phases + full 35-lesson catalog (titles verbatim from the design README).
-- Content (lesson_content + quiz_questions/options) for the 30 core lessons
-- is seeded separately by supabase/seed/002_lesson_content.sql (generated).
-- The 5 Certification lessons stay status='stub' — "Coming soon".

insert into phases (id, title, subtitle, order_index) values
  ('beginner', 'Beginner', 'Start here — no experience needed.', 1),
  ('intermediate', 'Intermediate', 'Go deeper into how markets actually work.', 2),
  ('advanced', 'Advanced', 'Build a real long-term investing strategy.', 3),
  ('certification', 'Certification', 'Prove what you know and earn your certificate.', 4);

insert into lessons (phase_id, slug, order_index, title, status) values
  -- Beginner
  ('beginner', 'what-is-investing', 1, 'What is Investing?', 'stub'),
  ('beginner', 'stocks', 2, 'Stocks', 'stub'),
  ('beginner', 'etfs', 3, 'ETFs', 'stub'),
  ('beginner', 'mutual-funds', 4, 'Mutual Funds', 'stub'),
  ('beginner', 'risk-vs-return', 5, 'Risk vs Return', 'stub'),
  ('beginner', 'compound-interest', 6, 'Compound Interest', 'stub'),
  ('beginner', 'diversification', 7, 'Diversification', 'stub'),
  ('beginner', 'market-orders', 8, 'Market Orders', 'stub'),
  ('beginner', 'bull-vs-bear-markets', 9, 'Bull vs Bear Markets', 'stub'),
  ('beginner', 'reading-stock-charts', 10, 'Reading Stock Charts', 'stub'),
  -- Intermediate
  ('intermediate', 'financial-statements', 1, 'Financial Statements', 'stub'),
  ('intermediate', 'valuation', 2, 'Valuation', 'stub'),
  ('intermediate', 'pe-ratio', 3, 'P/E Ratio', 'stub'),
  ('intermediate', 'market-capitalization', 4, 'Market Capitalization', 'stub'),
  ('intermediate', 'dividend-investing', 5, 'Dividend Investing', 'stub'),
  ('intermediate', 'sector-rotation', 6, 'Sector Rotation', 'stub'),
  ('intermediate', 'economic-indicators', 7, 'Economic Indicators', 'stub'),
  ('intermediate', 'inflation', 8, 'Inflation', 'stub'),
  ('intermediate', 'interest-rates', 9, 'Interest Rates', 'stub'),
  ('intermediate', 'portfolio-allocation', 10, 'Portfolio Allocation', 'stub'),
  -- Advanced
  ('advanced', 'fundamental-analysis', 1, 'Fundamental Analysis', 'stub'),
  ('advanced', 'technical-analysis', 2, 'Technical Analysis', 'stub'),
  ('advanced', 'behavioral-finance', 3, 'Behavioral Finance', 'stub'),
  ('advanced', 'options-basics', 4, 'Options Basics', 'stub'),
  ('advanced', 'taxes', 5, 'Taxes', 'stub'),
  ('advanced', 'dollar-cost-averaging', 6, 'Dollar Cost Averaging', 'stub'),
  ('advanced', 'value-investing', 7, 'Value Investing', 'stub'),
  ('advanced', 'growth-investing', 8, 'Growth Investing', 'stub'),
  ('advanced', 'portfolio-rebalancing', 9, 'Portfolio Rebalancing', 'stub'),
  ('advanced', 'long-term-wealth-building', 10, 'Long-term Wealth Building', 'stub'),
  -- Certification (kept as stubs — out of scope for this pass)
  ('certification', 'beginner-certification-exam', 1, 'Beginner Certification Exam', 'stub'),
  ('certification', 'intermediate-certification-exam', 2, 'Intermediate Certification Exam', 'stub'),
  ('certification', 'advanced-certification-exam', 3, 'Advanced Certification Exam', 'stub'),
  ('certification', 'final-portfolio-review', 4, 'Final Portfolio Review', 'stub'),
  ('certification', 'certified-investor-exam', 5, 'Certified Investor Exam', 'stub');

insert into achievements (id, title, description, icon) values
  ('beginner_investor', 'Beginner Investor', 'Complete your first lesson.', '🏅'),
  ('ten_day_streak', '10-Day Streak', 'Learn for 10 days in a row.', '🔥'),
  ('first_profit', 'First Profit', 'Earn your first positive return on a holding.', '💰'),
  ('etf_explorer', 'ETF Explorer', 'Complete the ETFs lesson and buy your first ETF.', '📊'),
  ('diversification_master', 'Diversification Master', 'Hold positions across 4+ sectors at once.', '🧩'),
  ('quiz_master', 'Quiz Master', 'Score 100% on 5 lesson quizzes.', '🧠'),
  ('first_portfolio', 'First Portfolio', 'Make your first virtual trade.', '💼'),
  ('certified_beginner', 'Certified Beginner', 'Complete every Beginner phase lesson.', '🎓');

insert into certificates (id, title, phase_id) values
  ('beginner_investor_cert', 'Beginner Investor', 'beginner'),
  ('intermediate_investor_cert', 'Intermediate Investor', 'intermediate'),
  ('advanced_investor_cert', 'Advanced Investor', 'advanced'),
  ('certified_investor_cert', 'Certified Investor', 'certification');

insert into daily_challenge_questions (order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation) values
  (1, 'Nike''s earnings beat expectations. What usually happens to its stock?', 'b',
   'Right! When a company beats earnings expectations, investors often become more confident, pushing the price up.',
   'Not quite — stocks often rise after strong earnings beats, since it signals the business is performing better than expected.'),
  (2, 'Inflation is rising fast. Which is generally considered a safer investment?', 'b',
   'Correct! Assets that can grow in value tend to hold up better against inflation than cash sitting idle.',
   'Not quite — cash loses purchasing power during inflation, and fixed bonds can underperform. Growth assets tend to fare better.'),
  (3, 'Tesla dropped 10% in a day on no major news. What''s the most level-headed move?', 'b',
   'Exactly. Short-term swings are normal — the smart move is to check if anything fundamental actually changed, not react emotionally.',
   'Not quite — panic-selling or overreacting to a single day''s move usually hurts more than it helps.'),
  (4, 'Apple announces record revenue and raises guidance. What''s this a signal of?', 'b',
   'Right! Record revenue plus raised guidance usually signals strong business momentum, which investors view positively.',
   'Not quite — record revenue and raised guidance are strong positive signals about a company''s health.'),
  (5, 'Interest rates just rose. Which sector often gets pressured the most?', 'a',
   'Correct! Higher rates raise borrowing costs and discount future earnings more, which tends to hit growth stocks hardest.',
   'Not quite — rising rates typically pressure high-growth stocks the most, since their value depends on future earnings.');

insert into daily_challenge_options (question_id, option_key, label)
select id, 'a', 'It usually falls sharply' from daily_challenge_questions where order_index = 1
union all select id, 'b', 'It often rises, since results beat forecasts' from daily_challenge_questions where order_index = 1
union all select id, 'c', 'It always stays flat' from daily_challenge_questions where order_index = 1
union all select id, 'd', 'Earnings never affect the price' from daily_challenge_questions where order_index = 1
union all select id, 'a', 'Long-term fixed-rate bonds' from daily_challenge_questions where order_index = 2
union all select id, 'b', 'Assets like stocks or real estate that can grow with prices' from daily_challenge_questions where order_index = 2
union all select id, 'c', 'Keeping all cash under the mattress' from daily_challenge_questions where order_index = 2
union all select id, 'd', 'None of these matter during inflation' from daily_challenge_questions where order_index = 2
union all select id, 'a', 'Panic sell everything immediately' from daily_challenge_questions where order_index = 3
union all select id, 'b', 'Review your plan — a single-day dip rarely changes long-term fundamentals' from daily_challenge_questions where order_index = 3
union all select id, 'c', 'Buy 10x more with borrowed money' from daily_challenge_questions where order_index = 3
union all select id, 'd', 'Ignore it completely forever' from daily_challenge_questions where order_index = 3
union all select id, 'a', 'The company may be struggling' from daily_challenge_questions where order_index = 4
union all select id, 'b', 'Strong business performance and growing confidence ahead' from daily_challenge_questions where order_index = 4
union all select id, 'c', 'The stock will definitely crash next' from daily_challenge_questions where order_index = 4
union all select id, 'd', 'Nothing — earnings reports are meaningless' from daily_challenge_questions where order_index = 4
union all select id, 'a', 'High-growth tech companies relying on future earnings' from daily_challenge_questions where order_index = 5
union all select id, 'b', 'Nothing changes when rates rise' from daily_challenge_questions where order_index = 5
union all select id, 'c', 'Grocery stores exclusively' from daily_challenge_questions where order_index = 5
union all select id, 'd', 'All sectors rise equally' from daily_challenge_questions where order_index = 5;
