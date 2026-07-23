-- Generated seed: lesson_content + quiz_questions + quiz_options for all 30 authored lessons.
-- Run after 001_curriculum_catalog.sql.

-- ===== what-is-investing =====
insert into lesson_content (lesson_id, learning_outcomes, concepts, market_insight, key_takeaways, common_mistakes, portfolio_challenge, lesson_summary, xp_reward, coins_reward)
select id, ARRAY['Explain what investing means and how it differs from saving and spending','Describe why inflation makes "just saving" a losing strategy over time','Distinguish between assets that can grow in value and things that don''t','Explain the basic relationship between risk and potential return','Make your first virtual investment with real (live-style) market prices']::text[], '[{"heading":"What Investing Actually Means","explanation":"Investing means using your money to acquire something — a stock, a fund, a piece of real estate — that has the potential to grow in value or generate income over time. It''s fundamentally different from saving, where you set money aside and it stays the same (plus a small amount of interest), and from spending, where money leaves your hands in exchange for something you consume right away. When you invest, you''re not spending money — you''re converting it into ownership. If you buy one share of a company, you now own a tiny sliver of that business: its factories, its brands, its future profits. If that business grows and becomes more valuable, your slice becomes more valuable too.","example":"Imagine two friends each have $1,000 in January. One keeps it in a checking account earning almost no interest. The other buys shares of a diversified stock index fund. Ten years later, the saver still has roughly $1,000 (minus what inflation quietly ate away). The investor, based on the stock market''s long-run historical average return of about 10% per year, could have roughly $2,594 — more than double — having done nothing except stay invested."},{"heading":"Why Your Money Needs to \"Work\" — Inflation and Purchasing Power","explanation":"Inflation is the gradual rise in prices over time, which means every dollar you own buys a little less each year. Historically, inflation in the U.S. has averaged around 3% annually. That sounds small, but compounded over decades, it adds up fast: $1,000 sitting in a drawer (or a low-interest account) today will only have the purchasing power of about $550 in 20 years at that rate. This is the core reason investing matters even if you''re not trying to get rich — it''s about not losing ground. Cash that isn''t earning a return above inflation is quietly shrinking in real terms every single year, even though the number on your bank statement stays the same or grows slowly.","example":"In 1990, a movie ticket cost about $4.75. Today it''s closer to $12. That''s inflation in action — the same dollar buys less and less over time. Someone who kept $100 in cash since 1990 can buy about 8 tickets today; the same $100 invested in the stock market''s average return would be worth well over $1,800 today — more than enough to keep pace with rising prices and then some."},{"heading":"Assets vs. Things That Don''t Grow","explanation":"Not everything you buy is an investment. An asset is something that has the potential to produce income or increase in value over time — stocks, real estate, a business you own, a bond. Cash sitting idle, a depreciating car, or a subscription service are not assets in this sense — they either lose value over time or provide no ongoing return. Understanding this distinction is the foundation of investing: you''re specifically looking for things that can compound in value, not just things that hold their price.","example":"A car loses roughly 20% of its value the moment you drive it off the lot, and continues depreciating every year after. A share of a well-run, growing company, by contrast, has historically tended to increase in value over long periods — not guaranteed, but structurally different: one is designed to lose value with use, the other is designed to grow with the success of a business."},{"heading":"Risk and Return — The Fundamental Trade-off","explanation":"Every investment carries some degree of risk — the chance that its value goes down instead of up, especially in the short term. Generally, investments that offer the potential for higher returns also carry higher risk of loss, and investments that are very safe (like a savings account) offer very low returns. There''s no way to get high returns with zero risk — if something claims to, that''s a red flag, not an opportunity. This doesn''t mean investing is gambling. Risk in investing is usually measurable and manageable — through diversification, time horizon, and understanding what you actually own.","example":"A U.S. Treasury bond is considered very low risk and might return around 4–5% a year. A single, unproven tech startup stock might return 50%+ in a great year — or lose 90% in a bad one. A diversified stock market index fund sits in between: meaningfully more volatile than a bond in any given year, but with a long-term historical average return of about 10% a year and far less risk than betting on one individual company."}]'::jsonb, 'Right now, a broad U.S. stock market index (like the S&P 500) is trading around 5,842, up modestly from where it started the year. Zooming out: over the last 10 years, this same index has grown from roughly 2,000 to today''s level — despite two major downturns along the way (2020 and 2022). This is a live illustration of two ideas together: short-term dips happened, but the long-term trend has been up, and a diversified investment made a decade ago would be worth significantly more today than it started.', ARRAY['Investing means converting money into ownership of assets that can grow in value — it''s different from saving or spending.','Inflation quietly erodes the value of cash that isn''t invested — "doing nothing" with your money is not actually risk-free.','Assets (stocks, funds, real estate) have the potential to grow in value; most everyday purchases don''t.','Higher potential returns come with higher risk — there''s no such thing as a high-return, no-risk investment.','You don''t need to be wealthy to start — even small amounts invested consistently can compound significantly over time.']::text[], ARRAY['Treating investing like gambling — buying based on hype or a "hot tip" instead of understanding what you own.','Waiting for the "right time" — trying to perfectly time the market usually costs more than just starting and staying invested.','Confusing volatility with loss — a stock price dropping doesn''t mean you''ve "lost" money unless you sell.','Investing money you need soon — funds you''ll need within a year or two shouldn''t be exposed to market swings.','Checking prices constantly — obsessively watching daily price moves leads to emotional, short-term decisions that hurt long-term returns.']::text[], 'Using your $1,000 virtual cash balance, make your first virtual investment. Pick one stock or ETF from the Market screen that you believe has long-term growth potential, buy a small position, and write one sentence explaining your reasoning. This is low-stakes — it''s virtual money — but the goal is to practice the decision process, not just the click.', 'Investing is how you put money to work instead of letting it sit still and lose value to inflation. It means acquiring assets — not just spending or saving — with the understanding that risk and potential return are linked, and that short-term price swings are normal on the way to a long-term upward trend. You now know enough to make your first intentional investment decision — let''s do it.', 50, 20
from lessons where slug = 'what-is-investing';

with q_1 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 1, 'What best describes investing?', 'b', 'Exactly! Investing means putting your money into assets — like stocks or funds — that have the potential to grow in value over time.', 'Saving keeps money safe but stagnant; investing puts it to work in assets that can appreciate.'
  from lessons where slug = 'what-is-investing'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'Putting money in a savings account' from q_1
union all select id, 'b', 'Using money to buy assets that can grow in value' from q_1
union all select id, 'c', 'Spending money on things you need' from q_1
union all select id, 'd', 'Borrowing money from a bank' from q_1;

with q_2 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 2, 'Why does inflation matter to a new investor?', 'b', 'Inflation erodes what your money can buy over time, which is a key reason cash alone underperforms invested assets long-term.', 'Money that isn''t invested loses purchasing power as prices rise — that''s inflation''s effect.'
  from lessons where slug = 'what-is-investing'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'It makes stock prices predictable' from q_2
union all select id, 'b', 'It gradually reduces the purchasing power of idle cash' from q_2
union all select id, 'c', 'It only affects the government' from q_2
union all select id, 'd', 'It has no real effect on personal finances' from q_2;

with q_3 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 3, 'Which of these is considered an "asset" in the investing sense?', 'b', 'A share represents ownership in a business that can increase in value — the defining trait of an asset.', 'Assets have the potential to grow or produce income; consumables and depreciating items don''t.'
  from lessons where slug = 'what-is-investing'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'A leased car' from q_3
union all select id, 'b', 'A share of a growing company' from q_3
union all select id, 'c', 'A streaming subscription' from q_3
union all select id, 'd', 'Cash under a mattress' from q_3;

with q_4 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 4, 'What is generally true about the relationship between risk and return?', 'b', 'Return isn''t guaranteed at any risk level, but higher potential returns are generally paired with higher risk.', 'No investment offers a guaranteed higher return — but as potential return rises, so typically does risk.'
  from lessons where slug = 'what-is-investing'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'Higher risk always guarantees higher return' from q_4
union all select id, 'b', 'Higher potential return usually comes with higher risk' from q_4
union all select id, 'c', 'Risk and return are unrelated' from q_4
union all select id, 'd', 'Low-risk investments always outperform high-risk ones' from q_4;

with q_5 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 5, 'A stock''s price drops 15% in a week. Have you definitely lost money?', 'b', 'A price drop is a paper loss until you sell; if the price recovers, no loss was ever locked in.', 'Losses are only "real" once you sell at a lower price than you paid — until then, it''s an unrealized fluctuation.'
  from lessons where slug = 'what-is-investing'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'Yes, permanently' from q_5
union all select id, 'b', 'No — you only realize a loss if you sell' from q_5
union all select id, 'c', 'Yes, and you can never recover it' from q_5
union all select id, 'd', 'It doesn''t matter either way' from q_5;

with q_6 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 6, 'Which describes the historical long-term trend of diversified stock market indexes?', 'c', 'Despite periodic downturns, diversified indexes have historically trended upward over long time horizons.', 'Short-term drops happen, but the long-run historical direction has been upward.'
  from lessons where slug = 'what-is-investing'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'Perfectly flat' from q_6
union all select id, 'b', 'Trending downward' from q_6
union all select id, 'c', 'Trending upward over long periods, despite short-term dips' from q_6
union all select id, 'd', 'Completely random with no pattern' from q_6;

with q_7 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 7, 'Why is timing money you''ll need soon (e.g. within a year) poorly suited to investing?', 'b', 'Short-term market swings could force you to sell at a loss if you need the cash on short notice.', 'Money needed soon shouldn''t be exposed to the risk of a market downturn right before you need it.'
  from lessons where slug = 'what-is-investing'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'It isn''t — short-term money should always be invested' from q_7
union all select id, 'b', 'Markets can drop right when you need to withdraw' from q_7
union all select id, 'c', 'Banks won''t allow it' from q_7
union all select id, 'd', 'It has no bearing on investing decisions' from q_7;

with q_8 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 8, 'What''s the main risk of buying a stock purely because of a "hot tip"?', 'b', 'Investing without understanding the underlying business means you can''t judge whether the risk is reasonable.', 'Confidence from a tip doesn''t replace understanding what you''re actually buying and why.'
  from lessons where slug = 'what-is-investing'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'There is no risk if the tip is from someone confident' from q_8
union all select id, 'b', 'You may be taking on risk without understanding what you actually own' from q_8
union all select id, 'c', 'Hot tips are always accurate' from q_8
union all select id, 'd', 'It guarantees a loss' from q_8;

with q_9 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 9, 'Roughly how much has a diversified stock index historically returned per year, on average, over the long term?', 'b', 'Roughly 10% a year has been the long-run historical average for a diversified U.S. stock index, though any single year varies widely.', 'The commonly cited long-term historical average is close to 10% annually, not a guarantee for any given year.'
  from lessons where slug = 'what-is-investing'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'About 1%' from q_9
union all select id, 'b', 'About 10%' from q_9
union all select id, 'c', 'About 50%' from q_9
union all select id, 'd', 'It''s always negative' from q_9;

with q_10 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 10, 'What is the safest way to think about starting to invest as a beginner?', 'b', 'Starting small, diversifying, and only investing money you can leave alone builds a sound foundation.', 'You don''t need a large sum to start, and concentrating in one asset increases risk unnecessarily.'
  from lessons where slug = 'what-is-investing'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'Invest all your money in one exciting stock' from q_10
union all select id, 'b', 'Start with a diversified approach and only invest money you won''t need soon' from q_10
union all select id, 'c', 'Wait until you have $100,000 to start' from q_10
union all select id, 'd', 'Avoid investing entirely to avoid all risk' from q_10;

-- ===== stocks =====
insert into lesson_content (lesson_id, learning_outcomes, concepts, market_insight, key_takeaways, common_mistakes, portfolio_challenge, lesson_summary, xp_reward, coins_reward)
select id, ARRAY['Explain what owning a share of stock actually represents','Describe the main factors that move a stock''s price up or down','Distinguish between growth stocks and dividend-paying stocks','Explain the two ways investors can earn a return from a stock','Buy a first virtual stock position and explain your reasoning']::text[], '[{"heading":"What a Share of Stock Actually Is","explanation":"A share of stock is a tiny slice of ownership in a real company. When you buy stock, you become a part-owner, or shareholder, entitled to a proportional piece of the company''s value and, in some cases, a share of its profits paid out as dividends. Companies sell shares to raise money to grow their business, and in exchange, investors get a stake in whatever that company becomes. A stock''s price is simply what the market currently believes that ownership stake is worth - it isn''t fixed and can change constantly as new information arrives.","example":"Imagine a company has 1,000,000 shares outstanding and you buy 10 of them. You now own 0.001% of that company. If the company''s total value doubles over the next few years because it grows successfully, your 10 shares are worth roughly twice as much as when you bought them - because you truly own a piece of that growth."},{"heading":"What Moves a Stock''s Price","explanation":"Stock prices move because of supply and demand from millions of buyers and sellers reacting to news: earnings reports, economic data, interest rate changes, industry trends, and overall investor mood. In the short term, prices can swing on emotion, rumors, or headlines. Over the long term, however, a stock''s price tends to track the company''s actual profits and growth - businesses that consistently grow earnings tend to see their stock prices rise over time, even if the road there is bumpy.","example":"A company reports quarterly earnings that beat what analysts expected. More investors suddenly want to own the stock, demand outpaces supply, and the price jumps 8% in a day. Months later, if that same company gives cautious guidance about next quarter, the price might dip even though the company is still profitable - it''s less about whether a company is doing well and more about whether it''s doing better or worse than expected."},{"heading":"Growth Stocks vs. Dividend Stocks","explanation":"Growth stocks belong to companies that reinvest their profits into expanding the business - new products, new markets, new hires - rather than paying shareholders cash. Investors buy them hoping the stock price itself will rise significantly, though this comes with higher uncertainty. Dividend stocks tend to belong to larger, more established companies that pay a portion of profits back to shareholders regularly as cash, often with more stable (though usually slower-growing) stock prices.","example":"A young software company reinvests every dollar of profit into building new products and hiring engineers - it pays no dividend, but investors hope its stock price will grow substantially over time. A century-old utility company, by contrast, pays shareholders a steady 3% annual dividend, with its stock price historically moving up and down more gently."},{"heading":"How You Actually Make - or Lose - Money on a Stock","explanation":"There are two ways to earn a return from owning a stock: price appreciation, meaning you sell the shares for more than you paid, and dividends, which are cash payments some companies make regardless of whether the price is up or down. Losses happen if you sell for less than you paid, and in the worst case, if a company fails entirely, its stock can become worthless. Because your outcome with a single stock depends entirely on that one company, owning just one stock concentrates your risk far more than owning many companies at once.","example":"You buy 1 share at $50. A year later, it''s worth $65 and has paid $1 in dividends along the way. Your total return is $15 in price gains plus $1 in dividends, or $16 on your original $50 - a 32% return. If instead the company had a major scandal and the price fell to $20, you''d be down 60%, a reminder of how concentrated a single stock''s risk can be."}]'::jsonb, 'Right now, in this illustrative scenario, imagine several well-known large companies trading in the $150-$250 per share range, while the broad S&P 500 index sits around 5,800. These numbers are meant to give you a feel for typical price levels - remember, this is illustrative and not a live data feed, and real prices move throughout every trading day based on the factors you just learned about.', ARRAY['A stock share represents real, partial ownership of a company - not just a symbol on a screen','Prices reflect what investors collectively expect about a company''s future, not just today''s results','You can earn a return from a stock through price gains, dividends, or both','Growth stocks aim for price appreciation; dividend stocks pay steadier cash income','Owning a single stock concentrates risk, since your outcome depends on one company alone']::text[], ARRAY['Buying a stock just because its per-share price looks ''cheap'' without understanding the business','Putting a large share of savings into one stock, creating concentration risk','Chasing a stock after it has already risen a lot out of fear of missing out','Ignoring dividends when evaluating a stock''s total return','Panic-selling during normal price swings instead of thinking long term']::text[], 'Open the Market tab and look up a company whose products or services you actually use and understand. Using $50-$100 of your $1,000 virtual portfolio, buy a small position, then jot down one sentence explaining why you believe in that company''s long-term prospects - this is great practice for thinking like an owner, not just a trader.', 'Stocks give you real ownership in companies, and their prices move based on how investors collectively judge a company''s current and future performance. You can earn returns through price growth and dividends, but a single stock carries concentrated risk since your outcome rides entirely on one company. Understanding growth vs. dividend stocks - and resisting the urge to chase price alone - sets you up to make more thoughtful stock decisions.', 50, 20
from lessons where slug = 'stocks';

with q_1 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 1, 'What does owning a share of stock actually represent?', 'b', 'A share represents a proportional ownership stake in the company''s assets and future profits.', 'Owning stock means owning a small piece of the actual company, not lending it money or receiving guaranteed perks - lending money to a company is closer to buying a bond, not a stock.'
  from lessons where slug = 'stocks'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'A loan you''ve made to the company' from q_1
union all select id, 'b', 'Partial ownership in the company' from q_1
union all select id, 'c', 'A guarantee of dividend payments' from q_1
union all select id, 'd', 'A ticket to attend shareholder events' from q_1;

with q_2 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 2, 'Which of the following best describes what primarily drives a stock''s price over the long run?', 'b', 'Over the long term, stock prices tend to track a company''s real earnings and growth prospects.', 'While short-term price swings can be driven by news and sentiment, over years a stock''s price is anchored to the underlying business''s profitability and growth.'
  from lessons where slug = 'stocks'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'The day of the week it is traded' from q_2
union all select id, 'b', 'The company''s actual profits and growth' from q_2
union all select id, 'c', 'The color of the company''s logo' from q_2
union all select id, 'd', 'The number of employees at the company' from q_2;

with q_3 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 3, 'A company just reported earnings that beat analyst expectations, and its stock price jumps 8% the next day. What best explains this?', 'b', 'Good news often increases investor demand relative to available supply, pushing the price up.', 'Stock prices are set by buyers and sellers in the market; positive surprises about a company''s performance tend to draw in more buyers, raising the price.'
  from lessons where slug = 'stocks'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'The company issued more shares' from q_3
union all select id, 'b', 'Increased demand from investors reacting to positive news' from q_3
union all select id, 'c', 'The stock exchange raised the price automatically' from q_3
union all select id, 'd', 'Dividends were cancelled' from q_3;

with q_4 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 4, 'What is a key difference between a growth stock and a dividend stock?', 'b', 'Growth-oriented companies often plow profits back into the business rather than distributing cash to shareholders.', 'Growth companies typically prioritize reinvesting earnings to fuel expansion, while more mature companies are more likely to return cash via dividends.'
  from lessons where slug = 'stocks'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'Growth stocks are always foreign companies' from q_4
union all select id, 'b', 'Growth stocks typically reinvest profits for expansion instead of paying cash dividends' from q_4
union all select id, 'c', 'Dividend stocks can never rise in price' from q_4
union all select id, 'd', 'Growth stocks are risk-free' from q_4;

with q_5 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 5, 'Besides selling a stock for more than you paid, how else can you earn a return from owning it?', 'b', 'Some companies pay shareholders a portion of profits regularly as cash dividends, which is a return independent of price changes.', 'Total return from a stock includes both price appreciation and any dividend payments received along the way.'
  from lessons where slug = 'stocks'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'Free shipping on company products' from q_5
union all select id, 'b', 'Dividend payments' from q_5
union all select id, 'c', 'Tax refunds automatically' from q_5
union all select id, 'd', 'Guaranteed buybacks by the company' from q_5;

with q_6 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 6, 'Why is putting a large portion of your savings into a single stock considered risky?', 'b', 'With one stock, company-specific problems (bad management, lawsuits, competition) can hit your entire investment at once.', 'Concentrating money in a single company means there is no cushion if that specific company performs poorly, unlike spreading money across many companies.'
  from lessons where slug = 'stocks'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'Single stocks are illegal to hold long-term' from q_6
union all select id, 'b', 'Your outcome becomes entirely tied to one company''s performance' from q_6
union all select id, 'c', 'Single stocks never pay dividends' from q_6
union all select id, 'd', 'It''s not risky at all' from q_6;

with q_7 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 7, 'If a stock you own drops 15% in a month due to a broad market pullback but the company''s business is still healthy, what does this most likely represent?', 'b', 'Price swings driven by overall market sentiment don''t necessarily reflect a change in the company''s actual value or prospects.', 'Stock prices fluctuate constantly due to sentiment and market-wide factors; this volatility is not the same as a permanent loss unless you actually sell at the lower price.'
  from lessons where slug = 'stocks'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'A permanent loss of your money' from q_7
union all select id, 'b', 'Normal short-term volatility rather than a loss of the underlying business value' from q_7
union all select id, 'c', 'Proof the company is bankrupt' from q_7
union all select id, 'd', 'An accounting error by the stock exchange' from q_7;

with q_8 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 8, 'What happens to your investment if the company whose stock you own goes completely bankrupt?', 'b', 'Shareholders are typically last in line during bankruptcy, and stock can lose all its value if a company fails.', 'There is no guaranteed refund mechanism for stock losses; owning stock in a company that fails can mean losing some or all of the money invested in it.'
  from lessons where slug = 'stocks'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'You are guaranteed a full refund by the stock exchange' from q_8
union all select id, 'b', 'Your shares could become worthless' from q_8
union all select id, 'c', 'The government automatically reimburses you' from q_8
union all select id, 'd', 'Your shares convert into bonds' from q_8;

with q_9 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 9, 'Which statement about stock prices is most accurate?', 'b', 'Stock prices continuously update to reflect the market''s current collective judgment about a company''s value.', 'Prices move throughout each trading day as buyers and sellers reassess a company''s worth based on news, earnings, and broader conditions.'
  from lessons where slug = 'stocks'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'A stock''s price is fixed by the company and never changes' from q_9
union all select id, 'b', 'A stock''s price reflects what investors collectively believe the company is worth right now' from q_9
union all select id, 'c', 'A stock''s price only changes once a year' from q_9
union all select id, 'd', 'A stock''s price is set entirely by the government' from q_9;

with q_10 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 10, 'Why might a beginner investor want to avoid buying a stock purely because ''it''s cheap per share'' (e.g., $2 vs $200)?', 'b', 'A low share price says nothing about whether a company is fundamentally strong or a good investment - what matters is the underlying business.', 'The dollar price of one share is arbitrary and depends on how many shares a company has issued; it doesn''t by itself indicate whether a stock is undervalued or a sound investment.'
  from lessons where slug = 'stocks'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'Cheaper stocks are always frauds' from q_10
union all select id, 'b', 'Share price alone doesn''t tell you whether a company is a good value - it depends on the business fundamentals' from q_10
union all select id, 'c', 'Expensive stocks always outperform cheap ones' from q_10
union all select id, 'd', 'Cheap stocks cannot be sold quickly' from q_10;

-- ===== etfs =====
insert into lesson_content (lesson_id, learning_outcomes, concepts, market_insight, key_takeaways, common_mistakes, portfolio_challenge, lesson_summary, xp_reward, coins_reward)
select id, ARRAY['Explain what an ETF is and how it differs from owning a single stock','Describe how ETFs provide instant diversification','Distinguish between broad index ETFs and sector or thematic ETFs','Explain what an expense ratio is and why lower fees matter over time','Consider adding a diversified ETF to your virtual portfolio']::text[], '[{"heading":"What an ETF Is","explanation":"An ETF, or Exchange-Traded Fund, is a basket of many securities - often stocks - bundled together into a single security that trades on an exchange just like an individual stock. When you buy one share of an ETF, you''re not betting on just one company; you''re instantly getting fractional exposure to everything the ETF holds inside it, all through one simple purchase.","example":"Buying a single share of an S&P 500 ETF gives you exposure to roughly 500 different companies - from large tech firms to healthcare and retail businesses - in one transaction, instead of having to individually research and buy 500 separate stocks."},{"heading":"Instant Diversification","explanation":"Diversification means spreading your money across many different investments so that no single company''s bad news can sink your entire portfolio. ETFs make diversification easy and affordable for ordinary investors: because an ETF holds many companies at once, a sharp decline in any one of them only drags down the ETF''s overall value by a small amount, rather than by the full loss.","example":"Imagine an ETF holds 500 companies in roughly equal amounts. If one of those companies'' stock falls 50%, that event only pulls the entire ETF down by roughly 0.1% - a tiny dent compared to the 50% hit you''d take if that company were your only holding."},{"heading":"Index ETFs vs. Sector and Thematic ETFs","explanation":"Index ETFs track a broad market benchmark, such as the total U.S. stock market or the S&P 500, offering wide diversification and typically very low costs - many long-term investors use them as a core holding. Sector or thematic ETFs, on the other hand, focus on a narrower slice of the market, such as technology, healthcare, or clean energy. These can be a way to add a tilt toward an industry you believe in, but they concentrate risk in that industry and shouldn''t be treated as a substitute for a diversified core.","example":"A ''Total U.S. Stock Market ETF'' spans nearly every publicly traded U.S. company across every industry. A ''Clean Energy ETF,'' by contrast, holds only solar, wind, and electric-vehicle-related companies - a more concentrated bet that will rise and fall largely with that one industry''s fortunes."},{"heading":"Expense Ratios and Why Fees Matter","explanation":"ETFs charge a small annual management fee called an expense ratio, expressed as a percentage of your investment - often anywhere from about 0.03% to 0.75% or more. This fee is deducted automatically each year, and while it looks tiny, it compounds over decades and can meaningfully reduce your long-term returns. Broad index ETFs tend to have very low expense ratios, while niche or actively managed ETFs often charge more.","example":"Imagine investing $10,000 for 30 years at an 8% average annual return. With a 0.05% fee, you might end up with roughly $95,000. With a 0.75% fee eating into that same growth every year, you might end up closer to $77,000 instead - the fee difference alone costs almost $18,000 over three decades."}]'::jsonb, 'Right now, illustratively, popular broad-market ETFs tracking an index like the S&P 500 (around the 5,800 level) hold trillions of dollars combined, reflecting how widely investors have embraced low-cost diversification over the past couple of decades. As always, treat these figures as a general, illustrative snapshot rather than a live, up-to-the-second data feed.', ARRAY['An ETF bundles many securities into a single share that trades like a stock','Diversification through ETFs reduces the risk that comes from a single company''s problems','Broad index ETFs make solid low-cost core holdings; sector ETFs are more concentrated bets','Expense ratios chip away at returns over time, so lower fees are generally better, all else equal','ETFs trade continuously throughout the day, unlike traditional mutual funds']::text[], ARRAY['Assuming every ETF is automatically well-diversified, even narrow thematic ones','Ignoring the expense ratio when comparing similar ETFs','Unknowingly holding overlapping ETFs that own many of the same underlying companies','Treating a sector or thematic ETF as if it were a safe, diversified core holding','Trading ETFs frequently based on short-term price movements instead of a long-term plan']::text[], 'Head to the Market tab and look up a broad, low-cost index ETF. Consider allocating a portion of your $1,000 virtual portfolio to it as a diversified ''core'' position, and note in a sentence why spreading your money across many companies at once might reduce risk compared to picking individual stocks.', 'ETFs let you buy instant diversification in a single transaction, spreading your risk across many companies instead of betting on just one. Broad index ETFs are popular, low-cost core holdings, while sector or thematic ETFs offer more concentrated, higher-risk exposure to a specific industry. Paying attention to expense ratios matters, since even small fees compound over time and affect your long-term results.', 50, 20
from lessons where slug = 'etfs';

with q_1 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 1, 'What is an ETF?', 'b', 'An ETF (Exchange-Traded Fund) bundles many underlying securities into one tradeable share.', 'ETFs pool together many stocks or other assets into a single fund whose shares trade throughout the day on an exchange, unlike a bank account or a single company''s stock.'
  from lessons where slug = 'etfs'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'A single company''s stock' from q_1
union all select id, 'b', 'A basket of many securities that trades on an exchange like a single stock' from q_1
union all select id, 'c', 'A type of savings account' from q_1
union all select id, 'd', 'A government bond' from q_1;

with q_2 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 2, 'What is the main benefit of buying one share of a broad index ETF instead of one individual stock?', 'b', 'A single ETF share can give you exposure to hundreds of companies at once, spreading out company-specific risk.', 'ETFs are valuable mainly because they let you own many companies through one purchase, reducing the impact of any single company''s poor performance - they don''t eliminate fees or guarantee gains.'
  from lessons where slug = 'etfs'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'Guaranteed profits' from q_2
union all select id, 'b', 'Instant diversification across many companies' from q_2
union all select id, 'c', 'No fees at all' from q_2
union all select id, 'd', 'It cannot lose value' from q_2;

with q_3 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 3, 'How does an index ETF differ from a sector or thematic ETF?', 'b', 'Index ETFs aim to mirror a wide market (like the total stock market), while sector ETFs concentrate on one industry or trend.', 'Broad index ETFs spread risk across the whole market, while sector or thematic ETFs concentrate your money in one industry, which raises both potential reward and risk.'
  from lessons where slug = 'etfs'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'Index ETFs only hold bonds' from q_3
union all select id, 'b', 'Index ETFs track a broad market benchmark, while sector ETFs focus on a narrower industry or theme' from q_3
union all select id, 'c', 'Sector ETFs are always cheaper' from q_3
union all select id, 'd', 'There is no real difference' from q_3;

with q_4 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 4, 'What is an expense ratio?', 'b', 'The expense ratio is the yearly cost of owning a fund, taken as a small percentage of your invested assets.', 'Expense ratios are ongoing annual charges (not one-time), and they apply to individual investors'' fund holdings, gradually reducing net returns over time.'
  from lessons where slug = 'etfs'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'A one-time fee charged only when you sell' from q_4
union all select id, 'b', 'The annual fee charged by a fund, expressed as a percentage of your investment' from q_4
union all select id, 'c', 'A tax on dividends only' from q_4
union all select id, 'd', 'A fee only charged to institutional investors' from q_4;

with q_5 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 5, 'Why can a small difference in expense ratio (e.g., 0.05% vs 0.75%) matter a lot over 20-30 years?', 'b', 'Even small annual fees, compounded over decades, can add up to a large difference in your final investment balance.', 'Just as gains compound and grow over time, fees are deducted every year and compound too, so a seemingly small fee difference can cost tens of thousands of dollars over a long investment horizon.'
  from lessons where slug = 'etfs'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'It doesn''t matter at all over time' from q_5
union all select id, 'b', 'Fees compound negatively over time, similar to how returns compound positively' from q_5
union all select id, 'c', 'Higher fees always mean better performance' from q_5
union all select id, 'd', 'Fees are refunded after 10 years' from q_5;

with q_6 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 6, 'Which of these is a key difference between ETFs and traditional mutual funds?', 'b', 'Unlike mutual funds priced once daily, ETFs trade continuously during market hours at fluctuating prices.', 'ETFs are bought and sold on exchanges throughout the trading day at live prices, whereas traditional mutual funds are only priced and traded once per day after markets close.'
  from lessons where slug = 'etfs'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'ETFs can only be bought by banks' from q_6
union all select id, 'b', 'ETFs trade throughout the day at changing prices, like stocks' from q_6
union all select id, 'c', 'ETFs never charge any fees' from q_6
union all select id, 'd', 'ETFs are not diversified' from q_6;

with q_7 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 7, 'If one company inside a 500-company index ETF drops 50% in value, what is the likely impact on the overall ETF?', 'c', 'Because the troubled company is just one small piece of a large diversified basket, its decline has only a minor overall effect on the ETF.', 'In a diversified ETF holding hundreds of companies, one company''s steep decline is diluted across all the other holdings, so the ETF as a whole is affected only slightly, not equally to the single stock''s loss.'
  from lessons where slug = 'etfs'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'The ETF also drops 50%' from q_7
union all select id, 'b', 'The ETF is largely unaffected in the short term' from q_7
union all select id, 'c', 'A small, proportional drag on the ETF, since that company is a small fraction of the total' from q_7
union all select id, 'd', 'The ETF is automatically liquidated' from q_7;

with q_8 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 8, 'Why might a sector-specific ETF (e.g., a clean energy ETF) be considered riskier than a total market index ETF?', 'a', 'Sector ETFs concentrate exposure in one industry, so they rise and fall more with that specific industry''s conditions.', 'A sector ETF''s performance depends heavily on the fate of one industry, whereas a total market ETF spreads risk across many different industries and companies.'
  from lessons where slug = 'etfs'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'It holds fewer, more concentrated companies tied to one industry''s fortunes' from q_8
union all select id, 'b', 'It is not allowed to be sold on exchanges' from q_8
union all select id, 'c', 'It always has negative returns' from q_8
union all select id, 'd', 'It only holds bonds' from q_8;

with q_9 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 9, 'What is a smart way to check for overlap when holding multiple ETFs?', 'b', 'Checking underlying holdings helps you avoid unintentionally concentrating your portfolio in the same companies across ''different'' ETFs.', 'Different ETFs can hold many of the same large companies, so comparing their top holdings helps ensure you''re getting real diversification rather than duplicating the same exposure.'
  from lessons where slug = 'etfs'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'Assume there''s never overlap between different ETFs' from q_9
union all select id, 'b', 'Review each ETF''s top holdings to see if they own many of the same companies' from q_9
union all select id, 'c', 'Only buy ETFs from the same company' from q_9
union all select id, 'd', 'Overlap doesn''t matter for diversification' from q_9;

with q_10 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 10, 'Which of these is generally true about broad, low-cost index ETFs as a ''core'' holding for beginners?', 'b', 'Broad index ETFs combine wide diversification with low costs, which is why many beginners use them as a foundational holding.', 'While no ETF eliminates market risk or guarantees returns, broad index ETFs are popular starting points because they spread risk across many companies cheaply.'
  from lessons where slug = 'etfs'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'They guarantee a fixed annual return' from q_10
union all select id, 'b', 'They offer broad diversification and typically have low fees, making them a common long-term core holding' from q_10
union all select id, 'c', 'They can only be purchased by professional investors' from q_10
union all select id, 'd', 'They eliminate all investment risk' from q_10;

-- ===== mutual-funds =====
insert into lesson_content (lesson_id, learning_outcomes, concepts, market_insight, key_takeaways, common_mistakes, portfolio_challenge, lesson_summary, xp_reward, coins_reward)
select id, ARRAY['Explain what a mutual fund is and how it pools money from many investors','Distinguish actively managed mutual funds from index mutual funds','Describe how mutual funds are priced once daily, unlike ETFs','Explain how expense ratios and load fees affect a mutual fund investor''s returns','Compare mutual funds to ETFs to decide which structure fits a given goal']::text[], '[{"heading":"What a Mutual Fund Is","explanation":"A mutual fund pools money from many investors and invests it collectively into a basket of stocks, bonds, or other assets, typically overseen by a professional fund manager or a defined set of rules. When you invest in a mutual fund, you own ''shares'' of the fund itself, and the fund''s manager decides what the pooled money buys or sells inside it.","example":"Picture 10,000 everyday investors each contributing money into the same fund, together totaling $500 million. That pooled money gets invested across roughly 100 different companies, and each investor owns a proportional slice of the whole fund through the shares they hold - even someone who only contributed $500."},{"heading":"Actively Managed Funds vs. Index Funds","explanation":"Actively managed mutual funds employ a professional manager who tries to handpick investments that will beat the overall market - this research and decision-making comes with higher fees. Index mutual funds, by contrast, simply aim to hold everything within a benchmark, like the S&P 500, without trying to pick winners. Because index funds don''t pay for expensive research and stock-picking, they tend to charge much lower fees, and history shows most active funds fail to beat their benchmark over long periods once fees are factored in.","example":"An actively managed U.S. stock fund might charge a 1% annual expense ratio, meaning it has to outperform the market by more than 1% every year just to match the results of a similar index fund charging only 0.05%. Over many attempts, that''s a difficult bar to clear consistently."},{"heading":"How Mutual Funds Are Priced and Traded","explanation":"Mutual funds calculate their Net Asset Value, or NAV, once per trading day, after the market closes - and every buy or sell order placed that day executes at that same end-of-day price. This is different from ETFs, which trade continuously throughout the day at constantly changing prices. Some mutual funds also require a minimum initial investment amount.","example":"If you place an order to buy a mutual fund at 11am, you won''t actually know the exact price you paid until after the market closes that day. With an ETF, by contrast, you''d see the exact price the moment your order executes, say at 11:03am."},{"heading":"Fund Fees: Expense Ratios and Load Fees","explanation":"Like ETFs, mutual funds charge an ongoing expense ratio - an annual fee taken as a percentage of your invested assets. Some mutual funds also charge ''load fees,'' a sales charge applied when you buy (front-load) or sell (back-load) shares, sometimes as high as 3-5%. No-load, low-expense-ratio index mutual funds help investors avoid these extra costs entirely.","example":"If you invest $5,000 into a fund with a 5% front-load fee, $250 is deducted immediately as a sales charge before your money is even invested - meaning your investment starts $250 in the hole before it has a chance to grow."}]'::jsonb, 'Right now, illustratively, the mutual fund industry manages many trillions of dollars for everyday investors worldwide, and broad index-style funds tracking something like the S&P 500 (around the 5,800 level) remain some of the most widely held options. As with all figures here, treat this as an illustrative snapshot, not a live market feed.', ARRAY['A mutual fund pools money from many investors into one professionally run portfolio','Actively managed funds try to beat the market but often charge more and can underperform over time','Index mutual funds mirror a benchmark cheaply and are a popular ''boring but effective'' choice','Mutual funds price once per day (NAV), unlike ETFs which trade continuously','Load fees are an avoidable extra cost worth checking for before you invest']::text[], ARRAY['Assuming a fund''s strong past returns guarantee it will keep performing that way','Not checking for load fees or a high expense ratio before choosing a fund','Confusing a mutual fund''s once-daily NAV pricing with the live pricing of an ETF','Believing ''actively managed'' automatically means ''better managed''','Overlooking a fund''s minimum investment requirement before deciding to invest']::text[], 'Explore the Market tab and compare a broad, low-cost, index-style option to see how its approach mirrors what you just learned about index mutual funds. With your $1,000 virtual portfolio, consider setting aside a portion for a diversified, low-cost holding, and write a sentence comparing why you might choose a low-fee, broadly diversified option over a higher-fee, narrowly focused one.', 'Mutual funds pool money from many investors into a single professionally managed portfolio, priced once per day rather than continuously like ETFs. Actively managed funds try to beat the market but tend to charge more, while low-cost index mutual funds simply track a benchmark and have historically been hard to beat after fees. Watching for expense ratios and load fees helps ensure more of your money stays invested and working for you.', 50, 20
from lessons where slug = 'mutual-funds';

with q_1 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 1, 'What is a mutual fund?', 'b', 'A mutual fund gathers money from many investors and invests it collectively according to the fund''s strategy.', 'Mutual funds work by pooling contributions from many investors into a single professionally managed portfolio, rather than being a single stock, loan, or bond.'
  from lessons where slug = 'mutual-funds'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'A single stock traded on an exchange' from q_1
union all select id, 'b', 'A pooled investment where many investors'' money is combined and professionally managed' from q_1
union all select id, 'c', 'A type of bank loan' from q_1
union all select id, 'd', 'A government-issued savings bond' from q_1;

with q_2 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 2, 'What is the main goal of an actively managed mutual fund?', 'b', 'Active funds employ a manager (or team) who selects investments trying to outperform a benchmark.', 'Active management means a professional is making deliberate buy/sell decisions to try to beat the market, unlike index funds which simply track a benchmark.'
  from lessons where slug = 'mutual-funds'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'To exactly copy a market index' from q_2
union all select id, 'b', 'To have a manager pick investments intended to beat the market average' from q_2
union all select id, 'c', 'To only hold cash' from q_2
union all select id, 'd', 'To guarantee a fixed return' from q_2;

with q_3 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 3, 'Why do many actively managed funds underperform index funds over long periods?', 'b', 'Active funds tend to charge higher fees, and consistently beating the market is very difficult, so many lag behind low-cost index funds after costs.', 'The combination of higher ongoing fees and the challenge of reliably outguessing the market means many active funds fall short of simple, low-cost index funds over long horizons.'
  from lessons where slug = 'mutual-funds'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'Active funds are illegal in most countries' from q_3
union all select id, 'b', 'Higher fees and the difficulty of consistently picking winning investments eat into returns' from q_3
union all select id, 'c', 'Active funds only hold one stock' from q_3
union all select id, 'd', 'Index funds are not allowed to grow' from q_3;

with q_4 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 4, 'How is a mutual fund''s price (NAV) determined?', 'b', 'Mutual funds calculate their Net Asset Value once daily, after markets close, based on the value of their holdings.', 'Unlike ETFs or stocks, mutual fund shares are only priced once per trading day at the end-of-day NAV, not continuously throughout the day.'
  from lessons where slug = 'mutual-funds'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'It changes every second throughout the trading day' from q_4
union all select id, 'b', 'It is calculated once per day after the market closes' from q_4
union all select id, 'c', 'It never changes' from q_4
union all select id, 'd', 'It is set by the fund manager arbitrarily each morning' from q_4;

with q_5 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 5, 'If you place an order to buy a mutual fund at 11am, when do you find out the exact price you paid?', 'b', 'All mutual fund orders placed during the day execute at that day''s end-of-day NAV, calculated after the market closes.', 'Mutual funds don''t offer real-time pricing during the day; every order placed before the daily cutoff is filled at the same closing NAV price.'
  from lessons where slug = 'mutual-funds'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'Immediately at 11am' from q_5
union all select id, 'b', 'After market close that day, when the day''s NAV is calculated' from q_5
union all select id, 'c', 'The following week' from q_5
union all select id, 'd', 'You never find out the price' from q_5;

with q_6 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 6, 'What is a ''load fee'' on a mutual fund?', 'b', 'Some mutual funds charge a load fee - a sales commission - when you buy (front-load) or sell (back-load) shares.', 'A load fee is an extra sales charge some mutual funds apply on top of the expense ratio, and it''s avoidable by choosing no-load funds - it''s not a tax and it''s not something ETFs typically charge.'
  from lessons where slug = 'mutual-funds'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'The daily price of the fund' from q_6
union all select id, 'b', 'A sales charge applied when buying or selling shares of certain funds' from q_6
union all select id, 'c', 'A government tax on all investments' from q_6
union all select id, 'd', 'A fee that only applies to ETFs' from q_6;

with q_7 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 7, 'A fund charges a 5% front-load fee on a $5,000 investment. Approximately how much is actually invested initially?', 'b', 'A 5% front-load fee on $5,000 is $250, leaving $4,750 actually invested from day one.', 'Front-load fees are deducted immediately from your contribution before it''s invested, so a 5% load on $5,000 removes $250, leaving $4,750 working for you.'
  from lessons where slug = 'mutual-funds'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', '$5,000' from q_7
union all select id, 'b', '$4,750' from q_7
union all select id, 'c', '$5,250' from q_7
union all select id, 'd', '$2,500' from q_7;

with q_8 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 8, 'What is one major advantage of a low-cost index mutual fund?', 'b', 'Index mutual funds simply replicate a market benchmark at low cost, avoiding the higher fees and guesswork of active management.', 'There''s no guarantee against any single fund in any given year, but index funds'' low-cost, benchmark-tracking approach has historically been a reliable, simple long-term strategy.'
  from lessons where slug = 'mutual-funds'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'It guarantees you''ll beat every actively managed fund every year' from q_8
union all select id, 'b', 'It mirrors a benchmark cheaply without trying to pick individual winners' from q_8
union all select id, 'c', 'It can only be purchased by professional investors' from q_8
union all select id, 'd', 'It pays a fixed 10% return annually' from q_8;

with q_9 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 9, 'Which of these should you check before choosing a mutual fund?', 'b', 'These cost and access factors directly affect your net returns and whether you can even invest in the fund.', 'Mutual funds differ meaningfully in their fees (expense ratio, potential loads) and minimum investment amounts, all of which affect how much of your money actually works for you.'
  from lessons where slug = 'mutual-funds'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'Only the fund''s name' from q_9
union all select id, 'b', 'Expense ratio, load fees, and minimum investment requirement' from q_9
union all select id, 'c', 'The fund manager''s astrological sign' from q_9
union all select id, 'd', 'Nothing - all mutual funds are identical' from q_9;

with q_10 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 10, 'Which statement compares mutual funds and ETFs correctly?', 'c', 'This is the key structural difference: mutual funds settle at one daily NAV, while ETF prices move continuously during market hours.', 'ETFs trade on exchanges throughout the day at changing prices like stocks, whereas mutual funds are bought and sold at a single calculated price once per day.'
  from lessons where slug = 'mutual-funds'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'Mutual funds trade continuously all day like ETFs' from q_10
union all select id, 'b', 'ETFs are priced once a day like mutual funds' from q_10
union all select id, 'c', 'Mutual funds price once daily while ETFs trade throughout the day at live prices' from q_10
union all select id, 'd', 'There is no pricing difference between them' from q_10;

-- ===== risk-vs-return =====
insert into lesson_content (lesson_id, learning_outcomes, concepts, market_insight, key_takeaways, common_mistakes, portfolio_challenge, lesson_summary, xp_reward, coins_reward)
select id, ARRAY['Explain the fundamental trade-off between risk and expected return','Describe different types of investment risk, including market, concentration, inflation, and liquidity risk','Explain how time horizon affects how much investment risk may be appropriate','Describe how diversification reduces, but doesn''t eliminate, risk','Reflect on your own risk tolerance when allocating your virtual portfolio']::text[], '[{"heading":"The Fundamental Trade-off","explanation":"Risk and return are closely linked: to have a chance at higher returns, investors generally must accept the possibility of larger swings in value, including potential losses. Very low-risk options, like a savings account or short-term government bonds, tend to offer modest, more predictable returns. Higher potential returns, like those from stocks, come with a higher potential for loss along the way. There''s no such thing as a genuinely high return with zero risk - if an opportunity claims otherwise, that''s a red flag worth taking seriously.","example":"A savings account might offer a fairly predictable 4-5% annual return with very little chance of loss, while the stock market has historically averaged around 10% per year over long periods - but can also drop 30-40% in a single bad year before recovering."},{"heading":"Types of Investment Risk","explanation":"Risk comes in several different forms. Market risk is the chance that the entire market declines. Concentration risk comes from having too much money in one investment. Inflation risk is the danger that your returns won''t keep up with rising prices. Liquidity risk is the difficulty of quickly turning an asset into cash when you need it. Recognizing which risks apply to a given investment helps you manage them more deliberately.","example":"Real estate carries liquidity risk because it can take months to sell. A single stock carries concentration risk if it makes up a large share of your money. A savings account earning 1% interest carries inflation risk if prices are rising 3% a year, since your money''s real purchasing power quietly shrinks."},{"heading":"Time Horizon Changes How Much Risk Makes Sense","explanation":"The longer your money can stay invested before you need it, the more time it has to recover from a downturn - which is why a longer time horizon can support taking on more risk, such as investing in stocks. Money you''ll need soon, on the other hand, is generally better kept in safer, more liquid assets, since there''s little time to wait out a decline. Time horizon is one of the most personal factors in figuring out how much risk makes sense for you.","example":"Money set aside for retirement 30 years away can comfortably weather a stock market crash, since there''s ample time for markets to recover before that money is needed. Money you''ll need to pay rent next month should not be sitting in a volatile stock, since there''s no time to wait out a bad month."},{"heading":"Diversification Reduces - But Doesn''t Eliminate - Risk","explanation":"Spreading your investments across many companies, sectors, or asset classes smooths out the impact of any single investment performing badly, which meaningfully reduces concentration risk. However, diversification cannot fully protect against market risk: during a broad market downturn, most diversified portfolios decline too - usually less severely than concentrated ones, but they aren''t immune.","example":"During a sharp market downturn, a diversified index fund might fall around 20%, while a single company facing serious company-specific troubles in that same period could fall 70-90% or more - diversification cushions the blow but doesn''t prevent it entirely."}]'::jsonb, 'Right now, illustratively, it''s worth remembering that the S&P 500 fell roughly 19% during 2022 amid rising interest rates and inflation concerns, yet the index has since recovered and moved higher, sitting around the 5,800 level in this illustrative scenario. This history is a reminder that downturns are a normal part of investing risk, not necessarily a sign of permanent loss - though of course, past patterns never guarantee future results.', ARRAY['Higher expected returns generally come with higher risk - there''s no free lunch in investing','Risk shows up in different forms: market, concentration, inflation, and liquidity risk','Longer time horizons generally support taking on more investment risk','Diversification reduces single-investment risk but doesn''t eliminate broad market risk','Matching your risk level to your timeline and comfort helps you stick with your plan']::text[], ARRAY['Chasing high returns without understanding the risk behind them','Taking on too much risk with money that''s needed again soon','Believing diversification makes a portfolio completely safe from losses','Overlooking inflation risk in an all-cash, ''safe'' portfolio','Letting fear of risk keep money entirely out of investing for the long term']::text[], 'Take a moment to reflect on your own comfort with risk and how soon you might need your money. Using your $1,000 virtual portfolio, try allocating a portion to a lower-risk holding (like a bond ETF) and a portion to a higher-risk holding (like a stock or stock ETF), and note why that particular mix feels right for your goals and comfort level.', 'Risk and return move together: chasing higher potential gains means accepting higher potential losses, and no investment escapes this trade-off entirely. Understanding the different types of risk, along with your own time horizon, helps you choose an appropriate level of risk rather than one that''s too aggressive or too conservative for your situation. Diversification is a powerful tool for managing risk, but it reduces rather than eliminates it.', 50, 20
from lessons where slug = 'risk-vs-return';

with q_1 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 1, 'What is the fundamental trade-off between risk and return?', 'a', 'Investments offering higher expected returns typically expose investors to greater potential volatility or loss.', 'As a general rule, to seek higher returns investors must accept the possibility of larger losses along the way; investments claiming high returns with no risk should raise suspicion.'
  from lessons where slug = 'risk-vs-return'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'Higher potential returns generally come with higher potential risk' from q_1
union all select id, 'b', 'Lower risk always means higher returns' from q_1
union all select id, 'c', 'Risk and return are unrelated' from q_1
union all select id, 'd', 'All investments carry the exact same risk' from q_1;

with q_2 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 2, 'Which best describes ''concentration risk''?', 'a', 'Concentration risk arises when a large portion of your money depends on the fate of just one investment.', 'Putting too much into a single stock, sector, or asset means your overall outcome hinges heavily on that one investment''s performance, which is what concentration risk describes.'
  from lessons where slug = 'risk-vs-return'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'Risk from having too much money in one single investment or asset' from q_2
union all select id, 'b', 'Risk that only affects bonds' from q_2
union all select id, 'c', 'Risk that disappears with any investment' from q_2
union all select id, 'd', 'Risk caused by inflation only' from q_2;

with q_3 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 3, 'What is ''inflation risk''?', 'b', 'Inflation risk is the danger that low returns (like a low-interest savings account) fail to keep up with the rising cost of living.', 'Even ''safe'' assets carry inflation risk if their return rate is lower than the inflation rate, meaning your money''s real purchasing power shrinks over time.'
  from lessons where slug = 'risk-vs-return'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'The risk that a stock will double in value' from q_3
union all select id, 'b', 'The risk that your investment''s return won''t keep pace with rising prices over time' from q_3
union all select id, 'c', 'The risk of a stock exchange closing' from q_3
union all select id, 'd', 'The risk of paying too many trading fees' from q_3;

with q_4 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 4, 'Why does a longer time horizon generally allow for taking on more investment risk?', 'b', 'A long runway gives investments more opportunity to recover from temporary declines before you need to withdraw the money.', 'When money won''t be needed for many years, there''s more time for a volatile investment to recover from downturns, which is why longer horizons can support higher risk-taking.'
  from lessons where slug = 'risk-vs-return'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'Longer time horizons guarantee no losses' from q_4
union all select id, 'b', 'There''s more time to recover from downturns before the money is needed' from q_4
union all select id, 'c', 'Longer time horizons reduce a company''s earnings' from q_4
union all select id, 'd', 'Risk doesn''t relate to time horizon at all' from q_4;

with q_5 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 5, 'Which of these is an example of liquidity risk?', 'b', 'Liquidity risk refers to the difficulty or delay in converting an asset into cash when you need it.', 'Liquidity risk specifically describes assets, like real estate, that can''t be quickly and easily sold for cash without potentially accepting a lower price or long delays.'
  from lessons where slug = 'risk-vs-return'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'A savings account losing purchasing power to inflation' from q_5
union all select id, 'b', 'Owning real estate that could take months to sell if you suddenly needed cash' from q_5
union all select id, 'c', 'A stock price rising too quickly' from q_5
union all select id, 'd', 'A bond paying interest twice a year' from q_5;

with q_6 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 6, 'Does diversification eliminate all investment risk?', 'b', 'Diversification smooths out single-company risk, but during a broad market downturn, most diversified portfolios still decline, just typically less severely than concentrated ones.', 'Diversification helps protect against any one investment tanking your whole portfolio, but it cannot fully protect against a decline affecting the entire market at once.'
  from lessons where slug = 'risk-vs-return'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'Yes, diversified portfolios never lose value' from q_6
union all select id, 'b', 'No, diversification reduces concentration risk but not broad market risk' from q_6
union all select id, 'c', 'Yes, but only for bonds' from q_6
union all select id, 'd', 'No, diversification has no effect on risk at all' from q_6;

with q_7 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 7, 'Money you''ll need for rent next month should generally be kept in what kind of asset?', 'b', 'Short-term needs call for stable, easily accessible funds rather than assets that could be down in value when you need to withdraw.', 'Because volatile investments can be down in value at any given moment, money needed very soon should stay in safe, liquid places rather than in something that could lose value right before you need it.'
  from lessons where slug = 'risk-vs-return'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'A volatile individual stock' from q_7
union all select id, 'b', 'A safe, liquid asset like cash or a savings account' from q_7
union all select id, 'c', 'A single small-company stock' from q_7
union all select id, 'd', 'A concentrated sector ETF' from q_7;

with q_8 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 8, 'In a broad market downturn, how might a diversified index fund typically perform compared to a single struggling stock?', 'b', 'A diversified fund spreads the impact of any single company''s severe decline across many holdings, cushioning the overall blow.', 'While a diversified fund isn''t immune to market-wide declines, it typically falls less sharply than a single company facing serious company-specific trouble, since the fund''s other holdings help offset the loss.'
  from lessons where slug = 'risk-vs-return'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'The index fund would fall much further' from q_8
union all select id, 'b', 'The index fund would likely fall less severely than a concentrated position in one troubled company' from q_8
union all select id, 'c', 'They would always perform identically' from q_8
union all select id, 'd', 'The index fund is guaranteed to rise' from q_8;

with q_9 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 9, 'Which statement about ''no risk, high return'' investment offers is most accurate?', 'b', 'Legitimate investments don''t offer high returns without meaningful risk; claims otherwise are a red flag often associated with scams.', 'Because risk and return are fundamentally linked in real markets, any offer promising high returns with no risk should be treated as a warning sign rather than a genuine opportunity.'
  from lessons where slug = 'risk-vs-return'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'These are common and reliable' from q_9
union all select id, 'b', 'Such claims should be treated with suspicion, since risk and return are normally linked' from q_9
union all select id, 'c', 'These only exist for government bonds' from q_9
union all select id, 'd', 'These are guaranteed by all investment apps' from q_9;

with q_10 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 10, 'What is a reasonable way to match risk to your personal situation?', 'b', 'Aligning investment risk with your timeline and personal tolerance for volatility helps you build a plan you can actually stick with.', 'A sound approach weighs both how soon you''ll need the money and how much volatility you can handle emotionally, rather than ignoring risk or avoiding investing altogether.'
  from lessons where slug = 'risk-vs-return'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'Take on maximum risk regardless of when you''ll need the money' from q_10
union all select id, 'b', 'Consider your time horizon and comfort with volatility before choosing an allocation' from q_10
union all select id, 'c', 'Ignore risk entirely and pick investments at random' from q_10
union all select id, 'd', 'Always keep 100% of savings in cash forever' from q_10;

-- ===== compound-interest =====
insert into lesson_content (lesson_id, learning_outcomes, concepts, market_insight, key_takeaways, common_mistakes, portfolio_challenge, lesson_summary, xp_reward, coins_reward)
select id, ARRAY['Explain what compound interest means and how it differs from simple interest','Describe why time is one of the most powerful variables in compounding','Use the Rule of 72 to roughly estimate how long it takes an investment to double','Explain how compounding applies to reinvested dividends and investment returns','Apply compounding thinking to a decision in your virtual portfolio']::text[], '[{"heading":"Compound Interest vs. Simple Interest","explanation":"Simple interest is earned only on your original amount of money, called the principal, so it grows by the same flat amount every period. Compound interest, on the other hand, is earned on both your principal and on interest or gains you''ve already earned - essentially, ''interest on interest'' - which causes growth to accelerate the longer money stays invested.","example":"$1,000 earning 10% simple interest gains a flat $100 every year, year after year. $1,000 earning 10% compound interest gains $100 in year one (bringing the total to $1,100), then 10% of $1,100 - or $110 - in year two (bringing the total to $1,210), with the growth accelerating each year as the base gets larger."},{"heading":"Time Is the Most Powerful Variable","explanation":"Because each year''s growth builds on an increasingly larger base, compounding tends to accelerate especially in later years. This is why starting to invest early - even with small amounts - often beats starting later with larger amounts: the extra years of compounding can matter more than the extra dollars contributed.","example":"Investor A invests $200 a month from age 25 to 35 (10 years total) and then leaves the money untouched. Investor B invests $200 a month from age 35 to 65 (30 years total). At a 10% average annual return, Investor A - despite contributing far less money overall - can end up with a balance by age 65 that rivals or exceeds Investor B''s, simply because Investor A''s money had far more years to compound."},{"heading":"The Rule of 72","explanation":"The Rule of 72 is a quick mental shortcut: divide 72 by your expected annual rate of return (as a percentage) to estimate roughly how many years it will take an investment to double in value. It''s an approximation, not an exact calculation, but it''s a handy way to build intuition about compounding speed.","example":"At an 8% average annual return, 72 divided by 8 equals 9, so an investment would roughly double in about 9 years. At a 6% average annual return, 72 divided by 6 equals 12, so doubling would take roughly 12 years instead."},{"heading":"Compounding in Real Investments: Reinvested Dividends and Returns","explanation":"In real portfolios, compounding often shows up through reinvested dividends - using dividend cash payments to automatically buy more shares, which can then generate their own future gains and dividends - and through investment gains being left invested rather than withdrawn. Taking dividends as cash or regularly cashing out gains, rather than reinvesting them, interrupts this compounding snowball.","example":"A stock paying a 2% annual dividend that gets automatically reinvested buys a few more shares each year. Over 20 years, those extra reinvested shares - and the further gains and dividends they generate - can end up contributing a meaningful chunk of the investment''s total return, compared to simply taking the dividend as cash each year and spending it."}]'::jsonb, 'Right now, illustratively, the S&P 500 sits around the 5,800 level, and over long periods of history, the index has averaged roughly 10% per year including reinvested dividends - meaning $10,000 invested and left to compound for 20 years at that average rate could theoretically grow to somewhere in the neighborhood of $67,000, though actual year-to-year results vary widely and nothing is guaranteed.', ARRAY['Compound interest means earning returns on both your principal and your prior gains','Starting early matters more than starting with a large amount of money','The Rule of 72 gives a quick doubling-time estimate: 72 divided by the annual rate of return','Reinvesting dividends and gains keeps the compounding snowball rolling','Small, consistent contributions held for decades can grow into surprisingly large sums']::text[], ARRAY['Underestimating how much starting even a few years earlier can matter','Withdrawing or spending investment gains instead of letting them stay invested','Expecting compounding to produce dramatic results quickly, rather than accelerating mostly in later years','Ignoring fees, which compound negatively in the same way returns compound positively','Not reinvesting dividends automatically when that option is available']::text[], 'In your $1,000 virtual portfolio, look for an investment with a history of paying dividends, and consider holding it with the intention of reinvesting any dividends over the long term rather than treating it as quick cash. Write a sentence describing how letting your position grow untouched for many years, rather than trading in and out, could take advantage of compounding.', 'Compound interest accelerates your money''s growth by paying returns on both your original investment and your prior gains, which is why time is one of the most valuable ingredients in investing. Tools like the Rule of 72 help you estimate how quickly money can double, while reinvesting dividends and leaving gains untouched keeps the compounding process working in your favor. Starting early and staying consistent, even with modest amounts, can lead to substantial growth over the long run.', 50, 20
from lessons where slug = 'compound-interest';

with q_1 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 1, 'What distinguishes compound interest from simple interest?', 'b', 'Compound interest builds on itself because each period''s interest is calculated on a growing balance that includes prior interest.', 'Simple interest pays a flat amount based only on the original principal each period, while compound interest pays on the ever-growing balance, including past interest, causing growth to accelerate.'
  from lessons where slug = 'compound-interest'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'Compound interest is earned only on the original principal' from q_1
union all select id, 'b', 'Compound interest is earned on both the principal and previously earned interest' from q_1
union all select id, 'c', 'Simple interest grows faster over time' from q_1
union all select id, 'd', 'There is no real difference' from q_1;

with q_2 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 2, 'Why does starting to invest early matter so much for compounding?', 'b', 'Extra years let gains compound on top of gains, so time itself becomes one of the most powerful factors in long-term growth.', 'Compounding benefits from as many growth cycles as possible, so starting earlier - even with smaller amounts - gives money more time to build on itself compared to starting later with more money.'
  from lessons where slug = 'compound-interest'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'Early investors get better tax rates automatically' from q_2
union all select id, 'b', 'More years in the market allow more compounding cycles to build on each other' from q_2
union all select id, 'c', 'Early investing guarantees higher returns each year' from q_2
union all select id, 'd', 'It doesn''t matter when you start' from q_2;

with q_3 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 3, 'Using the Rule of 72, approximately how many years would it take to double an investment growing at 8% per year?', 'b', '72 divided by 8 equals 9, so at an 8% annual return, the investment would roughly double in about 9 years.', 'The Rule of 72 estimates doubling time by dividing 72 by the annual growth rate; at 8%, that''s 72/8 = 9 years.'
  from lessons where slug = 'compound-interest'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', '3 years' from q_3
union all select id, 'b', '9 years' from q_3
union all select id, 'c', '15 years' from q_3
union all select id, 'd', '24 years' from q_3;

with q_4 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 4, 'What does the Rule of 72 help estimate?', 'b', 'It''s a quick mental-math shortcut for estimating doubling time based on an annual growth rate.', 'The Rule of 72 is specifically a rough estimation tool for doubling time (72 divided by the annual rate of return), not a tool for taxes, prices, or share counts.'
  from lessons where slug = 'compound-interest'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'The exact tax owed on investment gains' from q_4
union all select id, 'b', 'Roughly how many years it takes an investment to double at a given rate of return' from q_4
union all select id, 'c', 'The exact price of a stock next year' from q_4
union all select id, 'd', 'How many shares to buy' from q_4;

with q_5 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 5, 'What happens when you reinvest dividends instead of taking them as cash?', 'b', 'Reinvested dividends purchase more shares, adding to your position and compounding future growth.', 'When dividends are reinvested rather than withdrawn as cash, they buy more shares of the investment, and those additional shares can then produce their own gains and dividends, fueling the compounding process.'
  from lessons where slug = 'compound-interest'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'The dividends disappear' from q_5
union all select id, 'b', 'The dividends buy additional shares, which can then generate their own future gains and dividends' from q_5
union all select id, 'c', 'Reinvesting dividends is illegal' from q_5
union all select id, 'd', 'Reinvesting always reduces your total return' from q_5;

with q_6 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 6, 'Which investor is likely to benefit most from compounding, all else being equal?', 'a', 'Starting earlier gives money more compounding cycles, often outweighing the impact of contributing more money later on.', 'More years invested generally means more compounding, so an earlier start - even with smaller contributions - can outperform a later start with larger contributions, depending on how many years each has to grow.'
  from lessons where slug = 'compound-interest'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'Someone who starts investing small amounts at age 25' from q_6
union all select id, 'b', 'Someone who starts investing larger amounts at age 45 with the same total years remaining' from q_6
union all select id, 'c', 'Someone who withdraws all gains as cash every year' from q_6
union all select id, 'd', 'Compounding benefits everyone equally regardless of start date' from q_6;

with q_7 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 7, 'Why does withdrawing investment gains regularly instead of leaving them invested slow down compounding?', 'b', 'Compounding relies on gains staying invested so they can generate further gains; withdrawing them removes that growing base.', 'Each dollar withdrawn is no longer part of the invested balance that generates future returns, so regularly pulling out gains interrupts the ''growth on growth'' effect that compounding depends on.'
  from lessons where slug = 'compound-interest'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'It doesn''t affect compounding at all' from q_7
union all select id, 'b', 'It removes money from the base that would otherwise keep generating additional growth' from q_7
union all select id, 'c', 'It increases your dividend rate' from q_7
union all select id, 'd', 'It automatically increases your risk tolerance' from q_7;

with q_8 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 8, 'How do fees affect compounding over a long period?', 'b', 'Because fees are deducted repeatedly over time from a growing balance, their negative effect compounds just as gains do.', 'Ongoing fees reduce the balance available to compound each year, so even a small annual fee can meaningfully shrink long-term growth due to the same compounding mechanism that grows returns.'
  from lessons where slug = 'compound-interest'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'Fees have no long-term effect' from q_8
union all select id, 'b', 'Fees compound negatively, reducing your balance similarly to how positive returns compound it upward' from q_8
union all select id, 'c', 'Fees only apply once at the very start' from q_8
union all select id, 'd', 'Fees always cancel out gains completely' from q_8;

with q_9 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 9, 'If you invest $1,000 at a 10% compound annual return, approximately how much interest do you earn in year 2 (compared to year 1)?', 'b', 'In year 2, the 10% return applies to $1,100 (the year-1 ending balance) rather than the original $1,000, so the dollar amount of interest grows.', 'Compound interest is calculated on the full current balance, which includes prior gains, so the dollar amount earned typically increases each year as the balance grows.'
  from lessons where slug = 'compound-interest'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'Exactly the same as year 1' from q_9
union all select id, 'b', 'More than year 1, because interest is now earned on the larger year-1 balance' from q_9
union all select id, 'c', 'Less than year 1' from q_9
union all select id, 'd', 'Zero, because compounding restarts each year' from q_9;

with q_10 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 10, 'What is the main takeaway about compounding for a long-term investor?', 'b', 'Time and consistency allow even modest regular contributions to compound into significant sums over decades.', 'Compounding applies across many types of investments and works best with time and consistency, meaning even modest, regular amounts invested for a long time can grow substantially - it isn''t limited to large sums or savings accounts, and it doesn''t stop after a set number of years.'
  from lessons where slug = 'compound-interest'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'Compounding matters only for large investment amounts' from q_10
union all select id, 'b', 'Small, consistent contributions held for a long time can grow substantially due to compounding' from q_10
union all select id, 'c', 'Compounding only works for savings accounts' from q_10
union all select id, 'd', 'Compounding stops working after 10 years' from q_10;

-- ===== diversification =====
insert into lesson_content (lesson_id, learning_outcomes, concepts, market_insight, key_takeaways, common_mistakes, portfolio_challenge, lesson_summary, xp_reward, coins_reward)
select id, ARRAY['Explain what diversification means and why it helps reduce investment risk','Describe how correlation between assets affects how much a portfolio''s risk is actually reduced','Distinguish diversification across asset classes, sectors, and geographies','Explain why diversification reduces risk but cannot eliminate market-wide (systematic) risk','Review your own virtual portfolio for signs of concentration and adjust it']::text[], '[{"heading":"What Diversification Really Means","explanation":"Diversification means spreading your money across multiple different investments instead of putting it all into one place. The idea is simple: if one investment performs badly, it shouldn''t be able to sink your entire portfolio, because other holdings can offset the damage. This mainly protects you against company-specific risk - the risk that one particular business runs into trouble (bad earnings, a scandal, a failed product) that has nothing to do with the market as a whole.","example":"Imagine two investors each with $1,000. One puts it all into a single small biotech company betting on one drug trial. When the trial fails, the stock drops 40% in a day, and the investor loses $400 in an instant. The other investor puts the same $1,000 into a fund holding 500 different companies. That same biotech failure barely registers in their portfolio, because it was one tiny slice of a much bigger, spread-out pie."},{"heading":"Correlation - Why Different Matters More Than Many","explanation":"Owning a lot of investments only helps if they don''t all move in the same direction at the same time. This is where correlation comes in: it describes how closely two investments'' prices tend to move together. Two highly correlated assets rise and fall together, so holding both doesn''t add much protection. Real diversification comes from combining assets with low or even negative correlation, so that a decline in one is more likely to be balanced out by stability or gains in another.","example":"An investor who owns 15 different airline stocks might feel diversified because they hold many companies, but during a global travel slowdown, nearly all airline stocks tend to fall together because they share the same underlying risks. That portfolio behaves more like one big bet on air travel than 15 separate ones."},{"heading":"Diversifying Across Asset Classes, Sectors, and Geography","explanation":"Diversification works on multiple levels. You can diversify across asset classes (stocks, bonds, real estate), across sectors within stocks (technology, healthcare, energy, consumer goods), and across geography (domestic companies vs. international ones). Each of these dimensions tends to react differently to the same economic events, so combining them can smooth out a portfolio''s overall ride.","example":"In 2022, many technology stocks fell sharply as interest rates rose, while energy company stocks climbed due to higher oil prices. An investor holding only tech stocks felt the full brunt of that decline, while someone holding a mix of tech, energy, and other sectors experienced a much gentler overall dip, because the energy gains helped offset the tech losses."},{"heading":"The Limits of Diversification - Systematic Risk","explanation":"Diversification is powerful, but it isn''t magic. It mainly reduces unsystematic risk - the risk tied to one company or industry. It does much less to protect against systematic risk, which is risk that affects the entire market at once, such as a recession, a spike in interest rates, or a global crisis. When systematic risk hits, even well-diversified portfolios tend to decline, just usually by less than a concentrated one, and they tend to recover as the broader market recovers.","example":"In March 2020, as COVID-19 lockdowns began, even highly diversified portfolios spanning many sectors and countries fell 20-30% in a matter of weeks, because the shock hit nearly the entire global economy at once. Still, diversified portfolios generally recovered in a more stable way than portfolios concentrated in the hardest-hit industries, like travel and hospitality."}]'::jsonb, 'Right now, in this illustrative scenario, the S&P 500 is trading around 5,800, with sector performance quite mixed under the surface: some technology names are leading the index higher on optimism about future growth, while certain energy and industrial stocks are lagging. A portfolio concentrated only in the leading sector would look great this month, but a diversified mix across sectors tends to smooth out these swings over time - remember, this is a simplified illustration to demonstrate the concept, not a live data feed or a prediction of what will actually happen next.', ARRAY['Diversification spreads risk so no single investment can sink your whole portfolio','Owning many similar investments (like stocks in one sector) is not the same as being truly diversified','Combining different asset classes, sectors, and geographies tends to smooth out returns','Diversification reduces company-specific risk but cannot eliminate market-wide risk','A broad index ETF is one of the simplest ways for beginners to diversify instantly']::text[], ARRAY['Putting most or all of your money into a single stock you feel strongly about','Assuming that owning many stocks automatically means you''re diversified, even if they''re all in the same sector','Chasing last year''s hottest sector and concentrating new money there','Ignoring correlation and assuming different tickers always behave independently','Expecting diversification to prevent all losses, including during broad market downturns']::text[], 'Open your virtual $1,000 portfolio and take a look at what you currently hold. If most of your money is sitting in one stock or one sector, use the Market tab to find a holding from a different sector or asset class (like a bond fund or an international ETF) and add a small virtual position to balance things out. Write one sentence explaining why the new pick diversifies your existing holdings.', 'Diversification is one of the most reliable ways to manage risk as an investor: by spreading your money across different companies, sectors, and asset types, you reduce your dependence on any single outcome. It won''t protect you from every kind of downturn, especially market-wide ones, but it remains a foundational habit for building a more resilient portfolio over time.', 50, 20
from lessons where slug = 'diversification';

with q_1 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 1, 'What is the main purpose of diversification?', 'b', 'Diversification spreads money across different investments so that a poor performance in any one holding has less impact on the whole portfolio.', 'Diversification does not guarantee profits or eliminate taxes - its purpose is to reduce risk by not depending on the fate of a single investment.'
  from lessons where slug = 'diversification'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'To guarantee profits every year' from q_1
union all select id, 'b', 'To reduce risk by spreading investments across different assets' from q_1
union all select id, 'c', 'To increase the price of a single stock' from q_1
union all select id, 'd', 'To avoid paying any taxes' from q_1;

with q_2 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 2, 'Which of the following portfolios is the LEAST diversified?', 'a', 'Putting all your money into a single company''s stock means your entire portfolio depends on that one company''s fortunes, which is the opposite of diversification.', 'The least diversified option is holding just one stock, since a single company''s problems can directly and fully affect your whole portfolio.'
  from lessons where slug = 'diversification'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', '100% in one company''s stock' from q_2
union all select id, 'b', 'A mix of stocks, bonds, and real estate funds' from q_2
union all select id, 'c', 'An S&P 500 index ETF' from q_2
union all select id, 'd', 'Stocks from 10 different industries across 3 countries' from q_2;

with q_3 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 3, 'Owning 15 different technology stocks is an example of:', 'b', 'Because all 15 stocks are in the same sector, they tend to be affected by the same industry trends, so this portfolio is less diversified than it looks.', 'Simply owning many stocks isn''t enough - if they''re concentrated in one sector, they can still move together (be highly correlated), limiting the risk-reduction benefit.'
  from lessons where slug = 'diversification'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'True diversification because there are many holdings' from q_3
union all select id, 'b', 'Limited diversification, since the stocks may move together during a tech downturn' from q_3
union all select id, 'c', 'No risk at all' from q_3
union all select id, 'd', 'International diversification' from q_3;

with q_4 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 4, 'What does "correlation" mean in the context of diversification?', 'b', 'Correlation describes how closely two investments'' prices move in relation to each other; low or negative correlation between holdings improves diversification.', 'Correlation is about how investments move relative to one another, not about quantity, interest rates, or taxes.'
  from lessons where slug = 'diversification'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'The total number of assets you own' from q_4
union all select id, 'b', 'The tendency of two investments to move in the same or opposite direction together' from q_4
union all select id, 'c', 'The interest rate on a savings account' from q_4
union all select id, 'd', 'The tax rate applied to investment gains' from q_4;

with q_5 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 5, 'Which combination generally offers better diversification?', 'b', 'Stocks and bonds often respond differently to economic conditions, so combining them tends to smooth out overall portfolio swings better than combining similar assets.', 'Assets from the same industry or company tend to move together, offering little diversification benefit; combining different asset classes like stocks and bonds usually reduces risk more effectively.'
  from lessons where slug = 'diversification'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'Two airline stocks' from q_5
union all select id, 'b', 'A stock ETF and a bond fund' from q_5
union all select id, 'c', 'Two stocks in the same company but different share classes' from q_5
union all select id, 'd', 'Two energy companies' from q_5;

with q_6 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 6, 'During the 2022 market decline, energy stocks often rose while technology stocks fell sharply. This illustrates:', 'b', 'Because different sectors can react differently to the same economic events, holding a mix of sectors can offset losses in one area with gains or stability in another.', 'This example shows sectors don''t always move together, which is why sector diversification can reduce overall portfolio swings, though it never guarantees against loss.'
  from lessons where slug = 'diversification'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'All stocks always move in the same direction' from q_6
union all select id, 'b', 'Diversification across sectors can cushion a portfolio when one sector struggles' from q_6
union all select id, 'c', 'Diversification guarantees a portfolio will never lose value' from q_6
union all select id, 'd', 'Energy stocks are risk-free' from q_6;

with q_7 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 7, 'Which of these risks does diversification NOT eliminate?', 'b', 'Market-wide (systematic) risk, such as a recession or global crisis, tends to affect nearly all investments to some degree, so diversification can''t fully remove it.', 'Diversification protects well against risks tied to a single company, like bankruptcy or a bad earnings report, but broad market-wide downturns still affect diversified portfolios.'
  from lessons where slug = 'diversification'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'The risk that one single company goes bankrupt' from q_7
union all select id, 'b', 'The risk of a market-wide downturn affecting almost all investments' from q_7
union all select id, 'c', 'The risk of one product recall hurting one company''s stock' from q_7
union all select id, 'd', 'The risk of one company''s earnings miss' from q_7;

with q_8 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 8, 'In March 2020, diversified portfolios still fell substantially during the COVID crash. This shows that:', 'b', 'Even well-diversified portfolios can decline during a broad market shock, because diversification mainly reduces company-specific risk, not risk affecting the entire market at once.', 'Diversification still provides real benefits over time, such as smoother recoveries, even though it cannot fully shield a portfolio from a market-wide event.'
  from lessons where slug = 'diversification'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'Diversification is useless' from q_8
union all select id, 'b', 'Diversification reduces but doesn''t eliminate all risk, especially systematic/market-wide risk' from q_8
union all select id, 'c', 'Only bonds fell during that period' from q_8
union all select id, 'd', 'Stocks are always risk-free after diversifying' from q_8;

with q_9 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 9, 'What is a simple way beginners can diversify without picking dozens of individual stocks?', 'b', 'A broad index ETF instantly spreads your money across hundreds of companies and industries, giving you built-in diversification in a single investment.', 'A single stock or cash-only approach doesn''t spread risk across multiple companies; a broad index ETF is a simple, common way to diversify with one purchase.'
  from lessons where slug = 'diversification'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'Put all money into one popular stock' from q_9
union all select id, 'b', 'Buy a broad index ETF that holds hundreds of companies' from q_9
union all select id, 'c', 'Keep all money in cash' from q_9
union all select id, 'd', 'Buy only stocks recommended by friends' from q_9;

with q_10 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 10, 'Which statement about diversification is TRUE?', 'b', 'By spreading investments across different assets, sectors, or regions, diversification helps reduce the impact of any one investment''s poor performance on the overall portfolio.', 'Diversification is not about guarantees or sheer quantity - it''s about spreading risk across investments that don''t all react to the same events in the same way.'
  from lessons where slug = 'diversification'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'It guarantees you''ll never lose money' from q_10
union all select id, 'b', 'It can help smooth out returns by reducing dependence on any single investment' from q_10
union all select id, 'c', 'It only applies to bonds' from q_10
union all select id, 'd', 'It means owning as many assets as physically possible, regardless of type' from q_10;

-- ===== market-orders =====
insert into lesson_content (lesson_id, learning_outcomes, concepts, market_insight, key_takeaways, common_mistakes, portfolio_challenge, lesson_summary, xp_reward, coins_reward)
select id, ARRAY['Define a market order and explain how it executes','Explain the difference between the bid price, ask price, and the spread','Distinguish a market order from a limit order and know when each might be used','Explain the risk of slippage in market orders during volatile or illiquid conditions','Place a virtual market order and observe how it fills']::text[], '[{"heading":"What Is a Market Order?","explanation":"A market order is an instruction to buy or sell a stock immediately at the best price currently available in the market. It prioritizes speed over price precision: you''re telling your broker \"get me in (or out) right now,\" rather than waiting for a specific price. For most heavily traded stocks and ETFs during normal market hours, market orders fill almost instantly at a price very close to what you saw when you clicked buy or sell.","example":"Say a popular ETF is trading at $50.00. You place a market order to buy 5 shares. Within a second or two, your order fills at very close to $50.00 per share, because there are many buyers and sellers actively trading that ETF at any given moment."},{"heading":"Bid, Ask, and the Spread","explanation":"Every actively traded stock has a bid price (the highest price a buyer is currently willing to pay) and an ask price (the lowest price a seller is currently willing to accept). The gap between them is called the bid-ask spread. When you place a market buy order, you typically pay a price near the ask. When you place a market sell order, you typically receive a price near the bid.","example":"A stock shows a bid of $49.95 and an ask of $50.05 - a $0.10 spread. If you place a market buy order, you''ll likely pay close to $50.05. If you instead place a market sell order, you''ll likely receive close to $49.95. For heavily traded stocks this spread is usually just a few cents; for thinly traded stocks it can be much wider."},{"heading":"Market Orders vs. Limit Orders","explanation":"A limit order lets you set the maximum price you''re willing to pay (for a buy) or the minimum price you''re willing to accept (for a sell). Unlike a market order, a limit order isn''t guaranteed to fill immediately - or at all - if the market never reaches your specified price. The trade-off is control over price versus certainty of execution.","example":"A stock is trading at $50. You place a limit buy order at $48, hoping to get a better price. If the stock never drops to $48, your order simply sits unfilled. Meanwhile, someone who placed a market order at the same moment bought immediately at around $50, accepting the current price in exchange for guaranteed, fast execution."},{"heading":"When Market Orders Can Surprise You - Slippage and Volatility","explanation":"Because a market order fills at whatever price is currently available, that price can shift in the brief moment between when you place the order and when it actually executes. This gap between the expected price and the actual fill price is called slippage. It''s usually tiny for large, heavily traded stocks during calm markets, but it can be significant for thinly traded stocks, right at the market open, or right after breaking news.","example":"A company reports disappointing earnings after the market closes. Overnight, the stock''s expected opening price drops from $50 to $45 as investors react to the news. If you placed a market order with the previous evening''s price in mind, it would actually fill much closer to the new $45 level once trading resumes, not the $50 you may have expected."}]'::jsonb, 'In this illustrative scenario, imagine the S&P 500 is hovering around 5,800 on a fairly calm trading day, with tight bid-ask spreads of just a few cents on major index ETFs. Meanwhile, a small, thinly traded company might show a much wider spread - say, a $2 gap between its bid and ask - because far fewer people are actively trading it. This is a simplified illustration meant to show how liquidity affects order execution, not a real-time market snapshot.', ARRAY['A market order executes immediately at the best currently available price','Market buy orders fill near the ask price; market sell orders fill near the bid price','Limit orders offer price control but no guarantee of immediate (or any) execution','Slippage - a fill price different from what you expected - is more likely in volatile or thinly traded stocks','Sticking to liquid, heavily traded investments during regular market hours generally means more predictable fills']::text[], ARRAY['Placing a large market order in a thinly traded stock without checking the spread first','Placing a market order immediately after major news or right at the market open, when prices can be jumping around','Assuming a market order will always fill at the exact price last displayed on screen','Confusing a market order with a limit order and being surprised when a limit order doesn''t fill','Not checking the bid-ask spread before trading a less popular stock']::text[], 'Head to the Market tab and pick a liquid, well-known stock or ETF from your watchlist. Place a small virtual market order to buy a share or two, then check the fill price against the bid and ask you saw right before placing it. Note in one sentence how close (or different) the fill price was from what you expected.', 'Market orders are the simplest, fastest way to buy or sell an investment, executing at whatever price is currently available. Understanding the bid-ask spread and the risk of slippage - especially in volatile or thinly traded stocks - helps you use market orders confidently and know when a limit order might serve you better.', 50, 20
from lessons where slug = 'market-orders';

with q_1 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 1, 'What is a market order?', 'a', 'A market order tells your broker to execute the trade right away at whatever price is currently available in the market.', 'A market order prioritizes speed of execution over price, filling immediately at the best current price rather than waiting for a specific price or schedule.'
  from lessons where slug = 'market-orders'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'An order to buy or sell a stock immediately at the current best available price' from q_1
union all select id, 'b', 'An order that only executes once a year' from q_1
union all select id, 'c', 'An order to buy stock at a fixed price no matter what' from q_1
union all select id, 'd', 'A type of savings account' from q_1;

with q_2 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 2, 'In a market order to buy, you typically pay a price close to the:', 'b', 'The ask price is what sellers are currently willing to accept, so a market buy order fills at or near that price.', 'Buyers pay near the ask price (what sellers want), while sellers receive near the bid price (what buyers offer) - not a historical or averaged price.'
  from lessons where slug = 'market-orders'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'Bid price' from q_2
union all select id, 'b', 'Ask price' from q_2
union all select id, 'c', 'Average price over the past year' from q_2
union all select id, 'd', 'Price from yesterday''s close' from q_2;

with q_3 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 3, 'The "bid-ask spread" refers to:', 'b', 'The spread is the gap between the best bid (buyer''s offer) and best ask (seller''s offer) at any moment, and it affects the price you get on a market order.', 'The bid-ask spread is specifically about the gap between current buy and sell offers in the market, not about taxes, commissions, or yearly price ranges.'
  from lessons where slug = 'market-orders'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'The tax owed on a trade' from q_3
union all select id, 'b', 'The difference between the highest price a buyer will pay and the lowest price a seller will accept' from q_3
union all select id, 'c', 'The commission charged by a broker' from q_3
union all select id, 'd', 'The difference between a stock''s high and low price for the year' from q_3;

with q_4 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 4, 'Why might a market order fill at a worse price than expected during a fast-moving or volatile moment?', 'b', 'In fast-moving markets, prices can change in the fraction of a second it takes to execute your order, causing "slippage" from the price you saw when you clicked buy or sell.', 'Market orders fill at the current available price, which can move quickly during volatile periods - this rapid price movement, not broker interference, is why the fill price can differ from what you expected.'
  from lessons where slug = 'market-orders'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'Because market orders always fill at yesterday''s closing price' from q_4
union all select id, 'b', 'Because the price can shift between when you place the order and when it executes' from q_4
union all select id, 'c', 'Because market orders are illegal during volatility' from q_4
union all select id, 'd', 'Because brokers randomly change prices' from q_4;

with q_5 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 5, 'A limit order differs from a market order because a limit order:', 'b', 'A limit order only executes at your specified price or better, which means it might not fill immediately - or at all - if the market doesn''t reach that price.', 'Unlike a market order, a limit order trades certainty of execution for control over price, since it only fills at your chosen price or better.'
  from lessons where slug = 'market-orders'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'Always executes immediately regardless of price' from q_5
union all select id, 'b', 'Lets you set a specific maximum (buy) or minimum (sell) price, but may not fill right away' from q_5
union all select id, 'c', 'Can only be used for bonds' from q_5
union all select id, 'd', 'Guarantees the best possible price always' from q_5;

with q_6 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 6, 'Which situation carries the highest risk of significant slippage with a market order?', 'b', 'Thinly traded stocks have fewer buyers and sellers, and sudden news can cause prices to jump quickly, so a market order in that situation is more likely to fill far from the last quoted price.', 'Slippage risk is highest when trading volume is low and prices are moving quickly, such as a lightly traded stock reacting to breaking news - heavily traded, calm markets are more stable.'
  from lessons where slug = 'market-orders'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'Buying a large, heavily traded ETF during normal trading hours' from q_6
union all select id, 'b', 'Buying a thinly traded small stock right after a surprise news announcement' from q_6
union all select id, 'c', 'Buying the same ETF at the same calm time every day' from q_6
union all select id, 'd', 'Placing an order to buy a government bond fund' from q_6;

with q_7 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 7, 'If a stock''s bid is $49.95 and ask is $50.05, a market sell order would likely execute near:', 'b', 'A market sell order fills near the bid price, which is what buyers are currently willing to pay.', 'Sellers receive close to the bid price, while buyers pay close to the ask price - the sell side of the spread is the bid, not the ask.'
  from lessons where slug = 'market-orders'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', '$50.05' from q_7
union all select id, 'b', '$49.95' from q_7
union all select id, 'c', '$50.00 exactly, always' from q_7
union all select id, 'd', '$55.00' from q_7;

with q_8 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 8, 'Why might a beginner prefer a market order over a limit order?', 'b', 'Market orders are simple and execute quickly, which appeals to beginners who want to buy or sell right away without worrying about setting a specific price.', 'Market orders don''t guarantee the best price or avoid the spread - their main advantage is fast, straightforward execution, at the cost of some price control.'
  from lessons where slug = 'market-orders'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'It guarantees the lowest possible price' from q_8
union all select id, 'b', 'It prioritizes quick execution over controlling the exact price' from q_8
union all select id, 'c', 'It''s the only order type allowed for ETFs' from q_8
union all select id, 'd', 'It avoids the bid-ask spread entirely' from q_8;

with q_9 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 9, 'What is a practical way to reduce slippage risk when using market orders?', 'b', 'Highly traded stocks and ETFs during normal hours tend to have tighter spreads and more stable prices, reducing the chance of a market order filling far from the expected price.', 'Slippage tends to be worse in thinly traded stocks or right after major news; sticking to liquid investments during regular hours generally leads to more predictable fills.'
  from lessons where slug = 'market-orders'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'Always trade right after major news breaks' from q_9
union all select id, 'b', 'Trade liquid (heavily traded) stocks or ETFs during regular market hours' from q_9
union all select id, 'c', 'Only trade obscure stocks with very low daily volume' from q_9
union all select id, 'd', 'Avoid checking the bid-ask spread' from q_9;

with q_10 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 10, 'Which best describes when a market order is fully executed?', 'b', 'A market order is designed for speed - it matches with the best available price in the market almost immediately after you submit it.', 'Market orders execute promptly at the going market price rather than waiting for a target price or a specific time like day''s end.'
  from lessons where slug = 'market-orders'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'It waits until the stock reaches a target price you set' from q_10
union all select id, 'b', 'It typically fills nearly instantly at the best currently available price' from q_10
union all select id, 'c', 'It executes only at the end of the trading day' from q_10
union all select id, 'd', 'It never actually executes, just reserves shares' from q_10;

-- ===== bull-vs-bear-markets =====
insert into lesson_content (lesson_id, learning_outcomes, concepts, market_insight, key_takeaways, common_mistakes, portfolio_challenge, lesson_summary, xp_reward, coins_reward)
select id, ARRAY['Define a bull market and a bear market, including the common percentage thresholds used','Describe typical investor psychology and behavior during each type of market','Explain how bull and bear markets relate to broader economic cycles','Describe how markets have historically recovered from past bear markets over time','Apply a long-term perspective when evaluating a virtual portfolio during a downturn']::text[], '[{"heading":"Bull Markets - Rising Confidence","explanation":"A bull market describes a sustained period of rising prices, commonly defined as a climb of 20% or more from a recent low, accompanied by general investor optimism and often a growing economy. Bull markets can last months or even years, and they tend to reward patient, long-term investors who stay invested through the ups and downs along the way.","example":"From 2009 to early 2020, the S&P 500 experienced one of the longest bull markets in modern history, climbing from around 666 at its financial-crisis low to roughly 3,386 - a gain of over 400% over more than a decade, even though there were smaller pullbacks along the way."},{"heading":"Bear Markets - Sustained Declines","explanation":"A bear market describes a sustained decline in prices, commonly defined as a drop of roughly 20% or more from a recent high, usually accompanied by widespread pessimism and economic uncertainty. Bear markets can feel alarming while they''re happening, but historically they have tended to be shorter than the bull markets that follow them.","example":"In 2022, the S&P 500 fell about 25% from its January high to its October low, driven by rising interest rates and concerns about inflation. Investors who panic-sold near the bottom locked in losses, while those who stayed invested saw the index gradually recover over the following year."},{"heading":"The Psychology Behind the Cycles","explanation":"Bull and bear markets are shaped as much by human emotion as by economic fundamentals. In bull markets, rising prices build confidence, which can tip into overconfidence and \"fear of missing out\" (FOMO), pushing some investors to buy at increasingly high, less sustainable prices. In bear markets, falling prices trigger fear, which can lead to panic selling - often near the worst possible time.","example":"During the sharp COVID-19 crash in March 2020, some investors panicked and sold their holdings near the bottom, locking in steep losses. Others who held on, uncomfortable as it was, saw much of the market recover within months as conditions stabilized."},{"heading":"Bear Markets Don''t Last Forever - The Historical Recovery Pattern","explanation":"While every bear market feels uncertain in the moment, U.S. market history shows that every past bear market has eventually been followed by a recovery to new all-time highs. On average, past bear markets have lasted a matter of months, while the bull markets that followed have often lasted years. This pattern isn''t a guarantee about the future, but it''s a useful piece of historical context for staying calm during downturns.","example":"The COVID-19 bear market of 2020 was one of the fastest on record, with the S&P 500 falling over 30% in about a month before a new bull market began - one of the quickest reversals in market history, though outcomes like this are never guaranteed to repeat."}]'::jsonb, 'In this illustrative scenario, the S&P 500 is trading around 5,800, sitting well above the lows of its most recent bear market a few years back. That kind of gap between a past bear-market bottom and current levels is a useful (if simplified) reminder of how markets have historically trended upward over long stretches, even though they''ve passed through several sharp declines along the way. This is meant purely to illustrate the bull/bear concept, not to represent real-time data or predict what markets will do next.', ARRAY['A bull market is a sustained rise (commonly 20%+ from a low); a bear market is a sustained decline (commonly 20%+ from a high)','Investor psychology tends to swing between optimism (and overconfidence) in bull markets and fear (and panic) in bear markets','Bull and bear cycles are connected to broader economic conditions, though exact timing is unpredictable','Historically, U.S. bear markets have tended to be shorter than the bull markets that follow them','Reacting emotionally - chasing gains in a bull market or panic-selling in a bear market - tends to hurt long-term returns']::text[], ARRAY['Panic-selling investments near the bottom of a bear market out of fear','Trying to perfectly time the exact bottom or top of a market cycle','Assuming a bear market means investing itself is broken or no longer works','Getting swept up in FOMO and buying aggressively near the peak of a bull market','Checking portfolio value obsessively during a downturn, which tends to amplify anxiety and impulsive decisions']::text[], 'Take a look at your virtual portfolio and imagine it dropped 20% tomorrow, similar to a real bear market. Write one or two sentences on how you''d want to react based on what you''ve learned here - for example, whether you''d hold steady, and why - before checking whether your current holdings match that mindset.', 'Bull and bear markets are a normal, recurring part of investing, driven by both economic conditions and investor psychology. History shows that downturns have always eventually given way to recoveries, which is why staying level-headed - rather than reacting purely on fear or excitement - tends to serve long-term investors best.', 50, 20
from lessons where slug = 'bull-vs-bear-markets';

with q_1 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 1, 'A bull market is generally defined as:', 'b', 'A bull market describes an extended period of rising prices and investor optimism, typically measured as a 20%+ climb from a prior low.', 'A bull market is about a sustained upward trend and positive sentiment, not a one-day move or a decline, which would describe a bear market instead.'
  from lessons where slug = 'bull-vs-bear-markets'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'A drop of 20% or more from a recent high' from q_1
union all select id, 'b', 'A sustained rise in prices, often 20%+ from a recent low, with general optimism' from q_1
union all select id, 'c', 'A single day where stocks go up' from q_1
union all select id, 'd', 'A market that only includes bonds' from q_1;

with q_2 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 2, 'A bear market is generally defined as:', 'b', 'A bear market refers to a sustained drop, commonly around 20% or more from a recent peak, usually accompanied by fear and negative sentiment among investors.', 'A bear market is defined by a substantial, sustained decline and negative sentiment, not by a single bad trading day.'
  from lessons where slug = 'bull-vs-bear-markets'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'A rise of 20% or more from a recent low' from q_2
union all select id, 'b', 'A decline of roughly 20% or more from a recent high, along with widespread pessimism' from q_2
union all select id, 'c', 'Any single down day in the market' from q_2
union all select id, 'd', 'A period when only real estate loses value' from q_2;

with q_3 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 3, 'Historically, how have U.S. bear markets compared to bull markets in duration?', 'b', 'On average, past U.S. bear markets have been considerably shorter than the bull markets that followed, though exact timing always varies and isn''t guaranteed to repeat.', 'Historical data shows bear markets have generally been shorter-lived than the bull markets that follow, though every cycle is different and future patterns aren''t guaranteed.'
  from lessons where slug = 'bull-vs-bear-markets'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'Bear markets have typically lasted much longer than bull markets' from q_3
union all select id, 'b', 'Bear markets have historically tended to be shorter than the bull markets that follow them' from q_3
union all select id, 'c', 'They always last exactly one year' from q_3
union all select id, 'd', 'There''s no historical pattern at all' from q_3;

with q_4 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 4, 'What typically drives investor behavior during a bull market?', 'b', 'Rising prices tend to build investor confidence and optimism, though this can sometimes tip into overconfidence or excessive risk-taking near the top of a cycle.', 'Bull markets are associated with rising optimism, not fear - panic and pessimism are more characteristic of bear markets.'
  from lessons where slug = 'bull-vs-bear-markets'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'Widespread fear and panic selling' from q_4
union all select id, 'b', 'Growing optimism and confidence, which can sometimes lead to overconfidence' from q_4
union all select id, 'c', 'Complete indifference to stock prices' from q_4
union all select id, 'd', 'A total halt in trading' from q_4;

with q_5 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 5, 'What is a common, often costly, mistake investors make during a bear market?', 'b', 'Selling out of fear during a downturn locks in losses and can cause an investor to miss the eventual recovery, which historically has followed every past bear market.', 'Sticking to a plan, diversifying, or reviewing goals are generally sound responses; panic-selling during a downturn is the behavior most likely to turn a temporary paper loss into a permanent one.'
  from lessons where slug = 'bull-vs-bear-markets'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'Continuing to invest steadily according to their plan' from q_5
union all select id, 'b', 'Panic selling near the bottom, locking in losses' from q_5
union all select id, 'c', 'Diversifying their portfolio further' from q_5
union all select id, 'd', 'Reviewing their long-term goals' from q_5;

with q_6 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 6, 'Why do many long-term investors choose to stay invested through a bear market rather than sell everything?', 'b', 'Every past U.S. bear market has eventually been followed by a recovery to new highs, which is why many long-term investors avoid selling purely out of short-term fear.', 'Past recoveries are not a guarantee of future results, but the historical pattern of eventual recovery is a key reason many investors choose to stay invested rather than panic-sell.'
  from lessons where slug = 'bull-vs-bear-markets'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'Because prices never actually fall in a bear market' from q_6
union all select id, 'b', 'Because historically, markets have eventually recovered and reached new highs after past downturns' from q_6
union all select id, 'c', 'Because selling is illegal during a bear market' from q_6
union all select id, 'd', 'Because bear markets last forever' from q_6;

with q_7 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 7, 'The COVID-19 crash in March 2020 is often cited as an example of:', 'b', 'The 2020 COVID crash saw a roughly 20%+ decline happen in just a few weeks, making it one of the fastest bear markets in U.S. history, and it was followed by a rapid recovery.', 'That crash stands out for how quickly it happened and how quickly markets rebounded afterward, not for being unusually long or calm.'
  from lessons where slug = 'bull-vs-bear-markets'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'The longest bear market in history' from q_7
union all select id, 'b', 'One of the fastest bear markets on record, followed by a strong recovery' from q_7
union all select id, 'c', 'A period with no market volatility' from q_7
union all select id, 'd', 'A bull market' from q_7;

with q_8 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 8, 'What best describes "FOMO" (fear of missing out) risk during a strong bull market?', 'b', 'During euphoric bull markets, FOMO can push investors to buy assets simply because prices are rising quickly, sometimes without regard to valuation or risk, which can be costly if a downturn follows.', 'FOMO describes chasing rising prices out of emotion rather than careful evaluation, which can lead to buying at unsustainably high levels - it is not a cautious or risk-free strategy.'
  from lessons where slug = 'bull-vs-bear-markets'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'Investors buying cautiously and diversifying' from q_8
union all select id, 'b', 'Investors chasing rapidly rising prices without considering risk, potentially buying at inflated levels' from q_8
union all select id, 'c', 'Investors avoiding the market entirely' from q_8
union all select id, 'd', 'A guaranteed way to profit' from q_8;

with q_9 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 9, 'Which of these is generally the healthiest approach when your virtual (or real) portfolio drops significantly in a bear market?', 'b', 'Stepping back and evaluating your long-term goals, rather than making an emotional snap decision, is generally considered a healthier response to a downturn than panic or obsessive monitoring.', 'Selling out of fear, watching prices constantly, or giving up on investing altogether tend to increase stress and can lock in losses; a long-term, goal-based perspective is generally steadier.'
  from lessons where slug = 'bull-vs-bear-markets'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'Immediately sell everything to avoid further paper losses' from q_9
union all select id, 'b', 'Reassess based on your long-term goals and time horizon rather than reacting purely on fear' from q_9
union all select id, 'c', 'Check the portfolio value every five minutes' from q_9
union all select id, 'd', 'Assume investing no longer works' from q_9;

with q_10 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 10, 'Bull and bear markets are best understood as:', 'b', 'Bull and bear markets tend to reflect broader economic cycles - including growth, interest rates, and shifting investor sentiment - even though the exact timing is never predictable.', 'These cycles are a recurring feature of markets tied to the economy and investor psychology, not random one-time events or something limited to bonds.'
  from lessons where slug = 'bull-vs-bear-markets'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'Random events with no connection to the broader economy' from q_10
union all select id, 'b', 'Recurring cycles often connected to broader economic conditions like growth, interest rates, and investor sentiment' from q_10
union all select id, 'c', 'Something that happens only once every hundred years' from q_10
union all select id, 'd', 'Exclusive to the bond market' from q_10;

-- ===== reading-stock-charts =====
insert into lesson_content (lesson_id, learning_outcomes, concepts, market_insight, key_takeaways, common_mistakes, portfolio_challenge, lesson_summary, xp_reward, coins_reward)
select id, ARRAY['Read the basic components of a stock price chart, including the time and price axes','Interpret a basic candlestick, including open, high, low, and close','Explain what moving averages show and how they smooth out short-term price noise','Interpret trading volume alongside a price move','Use basic chart-reading skills to inform research on your virtual portfolio, without treating charts as guarantees']::text[], '[{"heading":"Anatomy of a Basic Price Chart","explanation":"Most stock charts show time along the horizontal (x) axis and price along the vertical (y) axis. As you move from left to right, you''re moving forward in time, and the height of the line or candles at each point shows the price at that moment. Charts can span a single day, a year, or many years, and zooming out to longer time frames often reveals a smoother overall trend, while zooming in shows more day-to-day noise.","example":"A one-year chart of a stock might show a gradual climb from $40 to $60 with small dips along the way. Zoomed in to just one volatile week within that year, the same stock might show a sharp V-shaped drop and recovery that looks dramatic up close but barely shows up on the full one-year view."},{"heading":"Candlesticks - Open, High, Low, Close","explanation":"A candlestick chart shows four key prices for each time period (often a day): the open (price at the start), close (price at the end), and the high and low (the highest and lowest prices reached). The thick \"body\" of the candle spans between the open and close, while the thin \"wicks\" above and below show the high and low. Candles are usually color-coded - commonly green (or hollow) when the close is higher than the open, and red (or filled) when the close is lower than the open.","example":"A stock opens the day at $50 and closes at $52, with a low of $49.50 and a high of $52.50 along the way. This would be shown as a green candle, with its body spanning $50 to $52 and short wicks above and below marking the $52.50 high and $49.50 low."},{"heading":"Moving Averages - Smoothing Out the Noise","explanation":"A moving average takes the average closing price over a set number of recent days - commonly 50 or 200 - and updates it daily, smoothing out short-term ups and downs to reveal the underlying trend. When a shorter-term moving average (like the 50-day) crosses above a longer-term one (like the 200-day), it''s sometimes called a \"golden cross\" and is watched by some as a potentially bullish signal, though it''s far from a guarantee.","example":"A stock''s daily price might bounce around wildly from day to day, but its 50-day moving average line moves much more smoothly, helping an investor see whether the stock has generally been trending up or down over the past couple of months, without getting distracted by single-day swings."},{"heading":"Volume - The Story Behind the Price Move","explanation":"Trading volume shows how many shares changed hands during a given period, and it''s usually displayed as bars beneath the price chart. A price move on high volume suggests many investors were actively participating, which can lend more weight to the move. The same size price move on very low volume may be less meaningful, since it involved relatively few buyers or sellers.","example":"A stock jumps 5% in a day after beating earnings expectations, accompanied by unusually high trading volume - suggesting broad investor interest in the news. Compare that to a stock that also jumps 5% but on unusually low volume, which might reflect just a few trades moving the price rather than a broad shift in sentiment."}]'::jsonb, 'In this illustrative scenario, imagine the S&P 500 is trading around 5,800 and sitting just above its 50-day moving average, with trading volume roughly in line with recent averages - a picture some chart-watchers might describe as a steady, unremarkable trend. As always, this is a simplified illustration to demonstrate how these chart elements fit together, not a live data feed or a forecast of what the market will actually do.', ARRAY['Stock charts plot price (vertical axis) against time (horizontal axis), and can be zoomed to different time frames','Candlesticks show open, high, low, and close for a given period, usually color-coded by whether price rose or fell','Moving averages smooth out day-to-day price noise to reveal a clearer underlying trend','Trading volume adds context, showing whether a price move had broad participation or was relatively thin','Charts are one useful research tool among several - not a guarantee of what will happen next']::text[], ARRAY['Treating chart patterns as guaranteed predictions of future price movement','Ignoring trading volume when evaluating whether a price move seems significant','Obsessing over minute-by-minute or day-to-day price noise instead of the broader trend','Assuming a single technical signal, like a golden cross, is certain to play out','Relying on charts alone while ignoring what the underlying company actually does or how it''s performing financially']::text[], 'On the Market tab, pull up the chart for one of your virtual holdings or watchlist tickers. Look at its 50-day and 200-day moving averages and its recent trading volume, then write one sentence describing the overall trend you observe and whether recent moves seem to have had strong or weak volume behind them.', 'Learning to read a basic stock chart - its price axis, candlesticks, moving averages, and volume - gives you a helpful way to understand a stock''s recent behavior. Used as one part of broader research, rather than a crystal ball, chart reading can add useful context to your investing decisions.', 50, 20
from lessons where slug = 'reading-stock-charts';

with q_1 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 1, 'On a typical stock price chart, the horizontal (x) axis usually represents:', 'b', 'The x-axis on a stock chart typically shows time, from a single day up to years, while the y-axis shows price.', 'Price is generally shown on the vertical axis, while the horizontal axis tracks the passage of time.'
  from lessons where slug = 'reading-stock-charts'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'Price' from q_1
union all select id, 'b', 'Time' from q_1
union all select id, 'c', 'Trading volume only' from q_1
union all select id, 'd', 'Company revenue' from q_1;

with q_2 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 2, 'In a daily candlestick, what does the "wick" (thin line above/below the body) represent?', 'b', 'The wicks (or shadows) show the highest and lowest prices the stock touched during that time period, while the body shows the open and close.', 'The wick specifically marks the day''s high and low price extremes; volume and dividends are shown through separate indicators, not the wick.'
  from lessons where slug = 'reading-stock-charts'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'The company''s dividend' from q_2
union all select id, 'b', 'The highest and lowest prices reached during that period' from q_2
union all select id, 'c', 'The trading volume for the day' from q_2
union all select id, 'd', 'The stock''s average price over the past year' from q_2;

with q_3 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 3, 'A green (or unfilled) candlestick typically indicates that:', 'b', 'A green (or often white/hollow) candle usually signals that the closing price was higher than the opening price for that period.', 'Candle color indicates the relationship between open and close prices - green/up typically means the close was higher than the open, while red/down means the opposite.'
  from lessons where slug = 'reading-stock-charts'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'The stock closed lower than it opened' from q_3
union all select id, 'b', 'The stock closed higher than it opened' from q_3
union all select id, 'c', 'The stock didn''t trade that day' from q_3
union all select id, 'd', 'The company went bankrupt' from q_3;

with q_4 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 4, 'What does a 50-day moving average show?', 'a', 'A moving average recalculates the average closing price over a rolling window (like 50 days) each day, which smooths out short-term price noise to reveal the underlying trend.', 'A moving average is a smoothed trend line based on recent historical prices - it does not predict a future price and is not simply the price from exactly one day in the past.'
  from lessons where slug = 'reading-stock-charts'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'The average price of a stock over the last 50 trading days, smoothing out daily noise' from q_4
union all select id, 'b', 'The exact price the stock will reach in 50 days' from q_4
union all select id, 'c', 'The total volume traded in the last 50 minutes' from q_4
union all select id, 'd', 'The stock''s price exactly 50 days ago' from q_4;

with q_5 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 5, 'A "golden cross" refers to:', 'b', 'A golden cross occurs when a shorter-term moving average (like the 50-day) crosses above a longer-term one (like the 200-day), and it''s often watched as a potentially bullish sign - though not a guarantee.', 'The golden cross is a specific moving-average crossover pattern that some traders view as bullish, but like all chart patterns, it is not a guaranteed predictor of future price direction.'
  from lessons where slug = 'reading-stock-charts'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'A stock hitting an all-time high' from q_5
union all select id, 'b', 'The 50-day moving average crossing above the 200-day moving average, often seen as a bullish signal' from q_5
union all select id, 'c', 'A guaranteed signal to buy that always predicts gains' from q_5
union all select id, 'd', 'A drop in trading volume' from q_5;

with q_6 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 6, 'Why is trading volume useful to look at alongside a price move?', 'b', 'When a big price move happens alongside high trading volume, it suggests many investors are participating, which can lend more weight to the move than a similar move on thin trading.', 'Volume adds context to a price move - a move with high participation is generally considered more significant than one on very light trading, though it still doesn''t guarantee future direction.'
  from lessons where slug = 'reading-stock-charts'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'Volume has no relationship to price moves' from q_6
union all select id, 'b', 'A price move on high volume often reflects stronger conviction than the same move on very low volume' from q_6
union all select id, 'c', 'Volume only matters for bonds' from q_6
union all select id, 'd', 'Higher volume always means the price will keep rising forever' from q_6;

with q_7 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 7, 'Reading stock charts (technical analysis) should generally be treated as:', 'b', 'Charts can reveal helpful trends and context about how a stock has been trading, but they don''t guarantee what will happen next and work best alongside other research.', 'Charts are useful as one input among many for research, but they cannot reliably predict exact future prices and shouldn''t fully replace understanding the underlying company.'
  from lessons where slug = 'reading-stock-charts'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'A guaranteed way to predict exact future prices' from q_7
union all select id, 'b', 'One tool among several, providing context and patterns rather than certainty' from q_7
union all select id, 'c', 'Completely irrelevant and never worth looking at' from q_7
union all select id, 'd', 'A replacement for understanding what a company does' from q_7;

with q_8 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 8, 'If a stock is trading well above both its 50-day and 200-day moving averages, this is often interpreted as a sign of:', 'b', 'Trading above both major moving averages is commonly read as a sign that a stock has been in an upward trend over both the shorter and longer term.', 'Being above key moving averages generally suggests upward momentum, not a downtrend or an absence of trend.'
  from lessons where slug = 'reading-stock-charts'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'A long-term downtrend' from q_8
union all select id, 'b', 'Relative short and long-term upward momentum' from q_8
union all select id, 'c', 'The company going out of business' from q_8
union all select id, 'd', 'No trend at all' from q_8;

with q_9 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 9, 'What is a common mistake beginners make when reading stock charts?', 'b', 'Chart patterns can offer useful context, but treating them as certain predictions ignores how unpredictable markets can be in the short term.', 'A common beginner mistake is over-trusting short-term patterns as sure things; using volume, long-term trends, and charts as one part of broader research are healthier habits.'
  from lessons where slug = 'reading-stock-charts'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'Considering volume alongside price' from q_9
union all select id, 'b', 'Treating short-term chart patterns as guaranteed predictions of future performance' from q_9
union all select id, 'c', 'Looking at long-term trends over months or years' from q_9
union all select id, 'd', 'Using charts as just one piece of broader research' from q_9;

with q_10 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 10, 'On the InvestiGo Market tab, looking at a stock''s chart alongside its moving averages and volume is most useful for:', 'b', 'Charts, moving averages, and volume together can give a helpful general picture of a stock''s recent trend and trading activity, which is useful context before deciding on any next step.', 'Charts provide helpful context about trend and participation, but they don''t guarantee outcomes, show company financials directly, or eliminate the value of doing further research.'
  from lessons where slug = 'reading-stock-charts'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'Guaranteeing a profitable trade' from q_10
union all select id, 'b', 'Getting a general sense of recent trend and how strongly the market has been participating in recent moves' from q_10
union all select id, 'c', 'Calculating the exact company revenue' from q_10
union all select id, 'd', 'Avoiding the need for any further research' from q_10;

-- ===== sector-rotation =====
insert into lesson_content (lesson_id, learning_outcomes, concepts, market_insight, key_takeaways, common_mistakes, portfolio_challenge, lesson_summary, xp_reward, coins_reward)
select id, ARRAY['Identify the 11 GICS sectors and classify them as cyclical, defensive, or sensitive','Explain how capital rotates between sectors across the phases of the economic cycle','Recognize which sectors have historically led or lagged in early, mid, and late cycle, and in recessions','Interpret relative sector performance (e.g., sector ETFs vs. the S&P 500) as a read on market sentiment','Evaluate a portfolio''s sector tilts and the risks that concentration in a single sector can introduce']::text[], '[{"heading":"GICS Sectors and Classification","explanation":"The Global Industry Classification Standard (GICS) organizes public companies into 11 sectors: Energy, Materials, Industrials, Consumer Discretionary, Consumer Staples, Health Care, Financials, Information Technology, Communication Services, Utilities, and Real Estate. Investors often group these into three broad behavioral buckets. Cyclical sectors (Consumer Discretionary, Industrials, Financials, Materials, Real Estate) have earnings closely tied to overall economic growth. Defensive sectors (Consumer Staples, Health Care, Utilities) sell goods and services people need regardless of economic conditions. Sensitive sectors (Technology, Energy, Communication Services) react to a mix of economic growth, commodity prices, and innovation cycles.","example":"In the early weeks of the 2020 COVID-19 downturn, Consumer Discretionary names tied to travel and in-person retail, along with Energy, fell sharply as demand evaporated. Meanwhile, Consumer Staples and Health Care companies held up comparatively well, illustrating the cyclical-versus-defensive divide."},{"heading":"The Economic Cycle and Sector Leadership","explanation":"Economies move through recurring phases: early recovery, mid-cycle expansion, late-cycle expansion, and recession/contraction. Historically, different sectors have tended to lead in each phase. Early recovery often favors Financials and Consumer Discretionary as credit conditions ease. Mid-cycle tends to broaden out to Industrials and Technology. Late-cycle has historically favored Energy and Materials. Recessions have tended to reward defensives like Utilities, Consumer Staples, and Health Care.","example":"Following the 2008-2009 financial crisis, as the Fed slashed rates and credit markets thawed in 2009-2010, Financials and Consumer Discretionary stocks were among the strongest performers of the early recovery, well before broader data confirmed the expansion."},{"heading":"Why Rotation Happens: Markets Are Forward-Looking","explanation":"Stock prices reflect expectations about the future, not just current conditions. Institutional money tends to rotate into or out of sectors months ahead of confirming economic data, based on signals like the yield curve or PMI trends. This is why sector leadership can shift well before a recession or recovery is officially recognized.","example":"In late 2023, as markets increasingly expected the Fed to begin cutting rates in 2024, rate-sensitive sectors like Real Estate began to rally in anticipation, months before any actual rate cut took place."},{"heading":"Reading Sector Rotation as a Portfolio Signal","explanation":"Investors often track the relative strength of sector ETFs against a broad benchmark like the S&P 500. Sustained outperformance by cyclical sectors can suggest growing optimism about growth, while a rotation into defensive sectors, even while the overall index sits near highs, can be an early signal of rising caution.","example":"In parts of 2007, defensive sectors like Utilities and Consumer Staples began quietly outperforming Consumer Discretionary even as the S&P 500 pushed to new highs, a divergence that in hindsight reflected building concern ahead of the 2008 downturn."}]'::jsonb, 'This is an illustrative scenario, not live data. Imagine the S&P 500 trading around 5,800 after a period of strength led largely by a handful of mega-cap Technology names. Suppose recent inflation readings come in cooler than expected and the market begins pricing in additional interest rate cuts later in the year. Capital might start rotating out of richly valued Technology holdings and into more rate-sensitive or cyclical areas like Real Estate, Industrials, or small-cap Financials, which had lagged during the prior rally.', ARRAY['The same macro conditions affect different sectors very differently, which is the basis for sector rotation','Cyclical sectors amplify economic swings; defensive sectors tend to dampen them','Sector leadership has historically followed loose patterns across the economic cycle, though not a fixed schedule','Rotation reflects the market''s forward-looking expectations, often shifting before official data confirms a change','A portfolio''s sector tilts materially affect its volatility and drawdown risk, even within a diversified fund']::text[], ARRAY['Chasing the previous quarter''s best-performing sector without asking whether it is already late in its cycle','Ignoring sector concentration risk, such as being overly weighted toward a single hot sector','Treating sector rotation as a precise, mechanically timed clock rather than a general tendency','Overreacting to a single day''s sector move as proof the economic cycle has turned','Confusing successful sector rotation calls with reliable stock-picking skill within a sector']::text[], 'Using your virtual portfolio, review your current holdings by GICS sector and compare those weights to a broad benchmark like the S&P 500. Identify whether you are overweight or underweight in any cyclical or defensive sector, then make one adjustment and note your reasoning.', 'Sector rotation describes how capital tends to flow between cyclical, defensive, and sensitive sectors as the economic cycle progresses, driven by markets'' forward-looking pricing. Tracking relative sector performance can offer useful context on market sentiment and portfolio risk.', 50, 20
from lessons where slug = 'sector-rotation';

with q_1 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 1, 'Which of the following best describes a ''cyclical'' sector?', 'b', 'Cyclical sectors like Consumer Discretionary, Industrials, and Financials have revenues tied closely to economic activity.', 'The other options describe defensive sectors, an inaccurate composition, or an unrelated dividend rule.'
  from lessons where slug = 'sector-rotation'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'One whose performance is largely independent of the economic cycle' from q_1
union all select id, 'b', 'One whose earnings and stock performance tend to rise and fall with economic growth' from q_1
union all select id, 'c', 'One that only includes technology companies' from q_1
union all select id, 'd', 'One that is legally required to pay dividends' from q_1;

with q_2 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 2, 'Which sector is generally classified as ''defensive''?', 'c', 'Consumer Staples sell goods used regardless of the economic environment, seeing relatively stable demand.', 'Discretionary, Industrials, and Materials depend heavily on economic strength and business investment cycles.'
  from lessons where slug = 'sector-rotation'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'Consumer Discretionary' from q_2
union all select id, 'b', 'Industrials' from q_2
union all select id, 'c', 'Consumer Staples' from q_2
union all select id, 'd', 'Materials' from q_2;

with q_3 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 3, 'During early economic recovery, which sectors have historically tended to lead?', 'b', 'As credit conditions ease early in a recovery, Financials and Consumer Discretionary often benefit from renewed borrowing and spending.', 'Defensive sectors tend to lag in early recovery as investors rotate toward growth-sensitive areas.'
  from lessons where slug = 'sector-rotation'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'Utilities and Consumer Staples' from q_3
union all select id, 'b', 'Financials and Consumer Discretionary' from q_3
union all select id, 'c', 'Only government bonds' from q_3
union all select id, 'd', 'Healthcare exclusively' from q_3;

with q_4 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 4, 'What does it mean when markets are described as ''forward-looking''?', 'b', 'Markets price in expectations for the future, so sector leadership often shifts before an economic turn is confirmed.', 'Prices aren''t limited to trailing data, and rotation isn''t delayed until formal confirmation.'
  from lessons where slug = 'sector-rotation'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'Stock prices only reflect the most recent earnings report' from q_4
union all select id, 'b', 'Investors and prices anticipate economic conditions expected months ahead, not just current data' from q_4
union all select id, 'c', 'Markets ignore economic data entirely' from q_4
union all select id, 'd', 'Sector rotation only happens after a recession is officially declared' from q_4;

with q_5 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 5, 'Persistent outperformance of defensive sectors while cyclicals lag, even near index highs, may signal what?', 'b', 'A shift toward defensive leadership often reflects growing caution, though it is a signal to weigh, not a certainty.', 'Sector rotation is a probabilistic signal, not a guarantee of recession timing or random.'
  from lessons where slug = 'sector-rotation'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'Certainty that a recession has already started' from q_5
union all select id, 'b', 'Growing market caution about the economic outlook' from q_5
union all select id, 'c', 'A guaranteed stock market crash within 30 days' from q_5
union all select id, 'd', 'Nothing meaningful; sector performance is random' from q_5;

with q_6 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 6, 'Which sector is typically considered ''sensitive,'' tied to both growth and commodity prices?', 'c', 'Energy earnings are tied to global commodity prices and demand, making it sensitive to growth and supply/demand shocks.', 'Utilities, Staples, and Healthcare are generally more defensive with less growth-tied demand.'
  from lessons where slug = 'sector-rotation'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'Utilities' from q_6
union all select id, 'b', 'Consumer Staples' from q_6
union all select id, 'c', 'Energy' from q_6
union all select id, 'd', 'Healthcare' from q_6;

with q_7 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 7, 'What is a common mistake with sector rotation strategies?', 'b', 'Sector leadership follows general patterns but timing isn''t fixed or precise; treating it like a rigid schedule can mislead.', 'Diversifying, reviewing periodically, and using ETFs to monitor are reasonable practices, not mistakes.'
  from lessons where slug = 'sector-rotation'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'Diversifying across all 11 sectors' from q_7
union all select id, 'b', 'Assuming the cycle moves through phases with precise, predictable timing' from q_7
union all select id, 'c', 'Reviewing sector weights periodically' from q_7
union all select id, 'd', 'Using sector ETFs to track relative performance' from q_7;

with q_8 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 8, 'In late-cycle expansion with elevated inflation, which sectors have historically held up better?', 'b', 'Continued demand pressure on commodities can support Energy and Materials earnings even as broader growth slows.', 'Discretionary and small-cap growth are typically more vulnerable late-cycle as financing costs rise.'
  from lessons where slug = 'sector-rotation'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'Consumer Discretionary and small-cap growth' from q_8
union all select id, 'b', 'Energy and Materials' from q_8
union all select id, 'c', 'Only cash' from q_8
union all select id, 'd', 'Newly IPO''d companies' from q_8;

with q_9 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 9, 'What is the GICS system used for?', 'b', 'GICS organizes companies into 11 sectors for consistent sector-level analysis.', 'GICS is a classification framework, not a valuation, dividend, or monetary policy tool.'
  from lessons where slug = 'sector-rotation'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'Calculating a company''s dividend yield' from q_9
union all select id, 'b', 'Classifying companies into standardized sectors and industries for comparison' from q_9
union all select id, 'c', 'Setting central bank interest rates' from q_9
union all select id, 'd', 'Determining a stock''s price-to-earnings ratio' from q_9;

with q_10 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 10, 'Why might an investor monitor sector rotation even holding a diversified index fund?', 'b', 'Even index investors benefit from understanding sector composition, since heavy weightings still shape a fund''s risk profile.', 'Sector rotation cannot time exact turns, and index funds still carry sector concentration.'
  from lessons where slug = 'sector-rotation'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'To time the exact bottom of every market cycle' from q_10
union all select id, 'b', 'To understand sector tilts within the fund and inform any active allocation decisions' from q_10
union all select id, 'c', 'Sector rotation is irrelevant to index fund holders' from q_10
union all select id, 'd', 'Index funds automatically eliminate all sector risk' from q_10;

-- ===== economic-indicators =====
insert into lesson_content (lesson_id, learning_outcomes, concepts, market_insight, key_takeaways, common_mistakes, portfolio_challenge, lesson_summary, xp_reward, coins_reward)
select id, ARRAY['Define GDP, the unemployment rate, PMI, and consumer confidence, and explain what each measures','Distinguish between leading, lagging, and coincident economic indicators','Explain typical market reactions when data comes in above or below expectations','Interpret the PMI 50 threshold and what readings above or below it imply','Combine multiple indicators to assess overall economic momentum rather than relying on any single data point']::text[], '[{"heading":"GDP: Gross Domestic Product","explanation":"GDP measures the total monetary value of all final goods and services produced within a country over a given period, most commonly reported quarterly as an annualized growth rate. Because it summarizes activity that has already happened, GDP is considered a lagging indicator.","example":"Suppose the advance estimate for a quarter shows GDP growth of 2.1% versus expectations of 1.8%. Markets may react positively, as it reduces near-term concerns about a slowdown, even though the data reflects activity from months earlier."},{"heading":"Unemployment Rate and the Jobs Report","explanation":"The monthly U.S. jobs report includes the unemployment rate, non-farm payrolls, and wage growth, closely tied to the Fed''s dual mandate. Because the labor market often lags the broader economy, changes in unemployment tend to confirm a cycle turn rather than predict it.","example":"If the unemployment rate rises from 4.0% to 4.3%, stocks might rally, as investors interpret weaker labor data as increasing odds of a rate cut, a dynamic often called bad news being good news."},{"heading":"PMI: Purchasing Managers'' Index","explanation":"PMI surveys ask purchasing managers about new orders, production, employment, and supplier deliveries. Readings above 50 indicate expansion; below 50 indicate contraction. Because it reflects forward-looking business decisions, PMI is considered a leading indicator.","example":"If the ISM Manufacturing PMI falls from 51 to 47, that shift into contraction could prompt investors to sell Industrials and Materials shares in anticipation of softer factory activity."},{"heading":"Consumer Confidence and Sentiment","explanation":"Surveys like the Conference Board Consumer Confidence Index ask households about current conditions and expectations. Because consumer spending makes up roughly two-thirds to three-quarters of U.S. GDP, shifts in confidence can foreshadow changes in future spending.","example":"If consumer sentiment drops sharply due to price concerns, even while retail spending still looks solid, that divergence can foreshadow a future pullback in discretionary spending."}]'::jsonb, 'This is an illustrative scenario, not live data. Picture the S&P 500 sitting near 5,800 ahead of a monthly jobs report and an ISM Services PMI release. Suppose expectations call for payroll growth of 180,000 and Services PMI of 52. If the jobs report comes in at 90,000 while PMI holds near 52, markets might interpret this as a slowing-but-not-collapsing economy, reinforcing bets on rate cuts.', ARRAY['GDP, unemployment, PMI, and consumer confidence each measure a different slice of the economy','Lagging indicators like GDP and unemployment confirm trends; leading indicators like PMI and confidence attempt to anticipate them','Markets often react more to the surprise relative to expectations than to the raw figure itself','The PMI 50 threshold is a simple but useful shorthand for expansion versus contraction','Combining multiple indicators gives a more reliable read on economic momentum than any single data point']::text[], ARRAY['Reacting to a single data release as if it definitively confirms a recession or a recovery','Ignoring the difference between leading and lagging indicators when interpreting news','Focusing only on the headline number and ignoring whether it beat or missed expectations','Assuming all indicators will always point in the same direction','Forgetting that early data releases are frequently revised in later reports']::text[], 'In your virtual portfolio journal, pick one upcoming economic release and write down what you expect and why, along with how two of your current holdings might react if the data comes in stronger or weaker than expected.', 'Economic indicators like GDP, unemployment, PMI, and consumer confidence each offer a different lens on economic health, and understanding whether an indicator is leading or lagging helps explain market reactions. No single release tells the whole story.', 50, 20
from lessons where slug = 'economic-indicators';

with q_1 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 1, 'What does GDP measure?', 'b', 'GDP measures the total monetary value of final goods and services produced within a country over a period.', 'Unemployment, market returns, and interest rates are measured by separate indicators.'
  from lessons where slug = 'economic-indicators'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'The unemployment rate in a country' from q_1
union all select id, 'b', 'The total value of goods and services produced in an economy over a period' from q_1
union all select id, 'c', 'The average stock market return' from q_1
union all select id, 'd', 'The interest rate set by the central bank' from q_1;

with q_2 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 2, 'GDP is generally considered what type of indicator?', 'b', 'GDP is a lagging indicator because it reports on activity that already occurred and is often revised.', 'Leading indicators like PMI attempt to signal future activity, whereas GDP looks backward.'
  from lessons where slug = 'economic-indicators'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'Leading' from q_2
union all select id, 'b', 'Lagging' from q_2
union all select id, 'c', 'Random' from q_2
union all select id, 'd', 'Real-time' from q_2;

with q_3 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 3, 'What is PMI primarily based on?', 'b', 'PMI is compiled from surveys of purchasing managers, making it a timely, forward-looking gauge.', 'PMI is not derived from tax data, trading volume, or balance sheets.'
  from lessons where slug = 'economic-indicators'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'Government tax revenue reports' from q_3
union all select id, 'b', 'Surveys of purchasing managers about new orders, production, and employment' from q_3
union all select id, 'c', 'Stock exchange trading volume' from q_3
union all select id, 'd', 'Central bank balance sheet size' from q_3;

with q_4 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 4, 'A Manufacturing PMI reading of 47 generally signals what?', 'b', 'PMI readings below 50 indicate contraction in the surveyed sector.', 'PMI is unrelated to unemployment rate, and no data point guarantees a market reaction.'
  from lessons where slug = 'economic-indicators'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'Strong economic expansion' from q_4
union all select id, 'b', 'Contraction in manufacturing activity' from q_4
union all select id, 'c', 'Exactly 47% unemployment' from q_4
union all select id, 'd', 'A stock market rally is guaranteed' from q_4;

with q_5 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 5, 'Why might stocks rally on a weaker-than-expected jobs report?', 'b', 'Softer growth data often raises expectations of looser policy, which can support stock valuations.', 'Investors don''t prefer unemployment itself; the reaction is about shifting rate expectations.'
  from lessons where slug = 'economic-indicators'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'Investors always prefer higher unemployment' from q_5
union all select id, 'b', 'Weaker labor data can raise expectations of central bank rate cuts, which supports asset prices' from q_5
union all select id, 'c', 'Jobs reports have no impact on markets' from q_5
union all select id, 'd', 'It signals guaranteed GDP growth next quarter' from q_5;

with q_6 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 6, 'Consumer confidence indexes are considered what type of indicator?', 'b', 'Since consumer spending is a large share of GDP, confidence shifts can foreshadow spending changes.', 'Confidence surveys are forward-looking, not backward-looking or irrelevant.'
  from lessons where slug = 'economic-indicators'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'Lagging' from q_6
union all select id, 'b', 'Leading, since they can foreshadow future consumer spending' from q_6
union all select id, 'c', 'Coincident only' from q_6
union all select id, 'd', 'Irrelevant to markets' from q_6;

with q_7 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 7, 'Which of these is an example of a leading indicator?', 'c', 'PMI surveys forward-looking business conditions, making it a leading indicator.', 'GDP, unemployment, and past earnings reflect activity that already happened.'
  from lessons where slug = 'economic-indicators'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'GDP for the prior quarter' from q_7
union all select id, 'b', 'The unemployment rate' from q_7
union all select id, 'c', 'PMI' from q_7
union all select id, 'd', 'Final corporate earnings for last year' from q_7;

with q_8 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 8, 'Why do markets often react more to whether data beats or misses expectations than the raw number?', 'b', 'Because expected data is already priced in, the deviation from forecasts triggers the price reaction.', 'Forecasts are widely published, raw figures are released, and markets react to a range of data beyond the Fed.'
  from lessons where slug = 'economic-indicators'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'Raw numbers are never published' from q_8
union all select id, 'b', 'Prices already reflect consensus expectations, so the surprise relative to forecasts moves markets' from q_8
union all select id, 'c', 'Analysts never publish forecasts' from q_8
union all select id, 'd', 'Markets only react to Fed statements' from q_8;

with q_9 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 9, 'Which combination best illustrates using multiple indicators together?', 'b', 'Combining indicators gives a more complete and timely read since each captures a different part of the economy.', 'Indicators frequently diverge, so relying on one or ignoring data provides an incomplete picture.'
  from lessons where slug = 'economic-indicators'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'Relying solely on last year''s GDP figure' from q_9
union all select id, 'b', 'Looking at GDP, unemployment, PMI, and consumer confidence together for a fuller picture' from q_9
union all select id, 'c', 'Ignoring all economic data and only watching stock prices' from q_9
union all select id, 'd', 'Using only one indicator because they always agree' from q_9;

with q_10 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 10, 'Non-farm payrolls primarily measure what?', 'b', 'Non-farm payrolls track the net change in paid employment across most sectors of the economy.', 'It is distinct from corporate profits, the unemployment rate itself, or market capitalization.'
  from lessons where slug = 'economic-indicators'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'Total corporate profits' from q_10
union all select id, 'b', 'The net change in the number of paid workers in the economy, excluding farm workers' from q_10
union all select id, 'c', 'The exact unemployment rate down to the decimal' from q_10
union all select id, 'd', 'Stock market capitalization' from q_10;

-- ===== inflation =====
insert into lesson_content (lesson_id, learning_outcomes, concepts, market_insight, key_takeaways, common_mistakes, portfolio_challenge, lesson_summary, xp_reward, coins_reward)
select id, ARRAY['Explain what CPI measures and the difference between headline and core CPI','Describe how central banks use interest rate policy to respond to inflation','Explain how inflation and rising rates affect stocks, bonds, and real assets differently','Identify sectors that have historically performed better or worse during periods of high inflation','Distinguish between demand-pull and cost-push inflation']::text[], '[{"heading":"Measuring Inflation: CPI and Core CPI","explanation":"The Consumer Price Index (CPI) tracks the price change over time of a representative basket of goods and services. Headline CPI includes all categories; core CPI excludes food and energy, which tend to be volatile. Markets and the Fed often focus on core CPI for a clearer read on the underlying trend.","example":"Suppose headline CPI comes in at 3.2% year-over-year while core CPI is 2.8%. Analysts often pay closer attention to the 2.8% core figure when assessing whether underlying inflationary pressure is easing."},{"heading":"Central Bank Response: Monetary Policy Tools","explanation":"Central banks operate under a dual mandate: price stability and maximum employment. When inflation runs persistently above target, commonly 2%, the Fed typically raises the federal funds rate to cool spending and investment, easing price pressure.","example":"Between 2022 and 2023, facing inflation that peaked near 9.1% year-over-year, the Fed raised its target rate from near 0% to a range of 5.25%-5.50%, one of the fastest hiking cycles in decades."},{"heading":"Inflation''s Effect on Asset Classes","explanation":"Bonds are hurt because fixed coupon payments buy less in real terms as prices rise. Stocks are mixed: companies with pricing power can protect margins, while others get squeezed. Real assets like commodities and TIPS often act as partial inflation hedges. Cash steadily loses purchasing power.","example":"In 2022, both stocks and bonds declined together as inflation surged and the Fed raised rates aggressively, an unusual breakdown of the typical diversification benefit."},{"heading":"Sector-Level Effects of Inflation","explanation":"Energy and Materials often benefit because revenues are tied to commodity prices. Financials can benefit from wider net interest margins. Growth-oriented sectors like Technology tend to be more vulnerable because valuations lean on future cash flows discounted more harshly as rates climb.","example":"During 2021-2022, the Energy sector was among the top-performing GICS sectors, while many unprofitable high-growth technology companies saw substantial valuation declines."}]'::jsonb, 'This is an illustrative scenario, not live data. Suppose the S&P 500 is trading around 5,800 and the latest CPI report shows headline inflation cooling to 2.4% from 3.0%, with core CPI easing to 2.6%. Markets might interpret the cooling trend as evidence tightening is working, raising expectations for rate cuts later in the year.', ARRAY['CPI measures price changes in a representative basket of goods and services; core CPI strips out volatile food and energy prices','Central banks primarily fight inflation by raising interest rates to slow borrowing, spending, and investment','Rising rates hurt bond prices directly and pressure stock valuations, especially for growth companies','Real assets like commodities, real estate, and TIPS can act as partial inflation hedges','Inflation''s effects vary meaningfully by sector, benefiting some like Energy while pressuring others like unprofitable growth stocks']::text[], ARRAY['Focusing only on headline CPI and ignoring the more stable core CPI trend','Assuming inflation affects all sectors and asset classes equally','Expecting central bank rate decisions to immediately show up in prices, when policy works with a lag','Holding large amounts of idle cash during high-inflation periods without considering its shrinking real value','Assuming inflation hedges like commodities or TIPS will perfectly offset inflation in every scenario']::text[], 'Review your virtual portfolio and identify how much exposure you have to sectors often considered more resilient to inflation, such as Energy or Materials, versus rate-sensitive growth holdings. Make a small adjustment and write a note on how you expect each type of holding to respond if inflation surprises to the upside.', 'Inflation, measured primarily through CPI, shapes central bank policy and ripples differently through stocks, bonds, real assets, and specific sectors. Understanding headline versus core inflation and which parts of the market tend to hold up helps investors interpret inflation-driven market moves.', 50, 20
from lessons where slug = 'inflation';

with q_1 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 1, 'What does CPI measure?', 'a', 'CPI tracks price changes of a fixed basket of goods and services, providing a widely used inflation gauge.', 'GDP measures production, unemployment measures joblessness, and earnings are a separate metric.'
  from lessons where slug = 'inflation'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'The change in prices of a representative basket of consumer goods and services over time' from q_1
union all select id, 'b', 'The total value of goods produced in the economy' from q_1
union all select id, 'c', 'The unemployment rate' from q_1
union all select id, 'd', 'Corporate earnings growth' from q_1;

with q_2 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 2, 'What is the key difference between headline and core CPI?', 'b', 'Core CPI strips out volatile food and energy prices to give a clearer read on underlying inflation trends.', 'Both are published monthly covering the same basic basket; the distinction is which volatile categories are excluded.'
  from lessons where slug = 'inflation'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'Headline excludes housing costs; core includes them' from q_2
union all select id, 'b', 'Core CPI excludes volatile food and energy prices, while headline includes all categories' from q_2
union all select id, 'c', 'They measure completely unrelated things' from q_2
union all select id, 'd', 'Core CPI is only calculated once a year' from q_2;

with q_3 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 3, 'How do central banks typically respond to persistently high inflation?', 'b', 'Raising the policy rate increases borrowing costs, slowing spending and helping bring inflation toward target.', 'Lowering rates would fuel inflation rather than cool it, and central banks do have established policy tools.'
  from lessons where slug = 'inflation'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'By lowering interest rates to encourage more borrowing' from q_3
union all select id, 'b', 'By raising interest rates to cool demand and borrowing' from q_3
union all select id, 'c', 'By eliminating all currency in circulation' from q_3
union all select id, 'd', 'They have no tools to influence inflation' from q_3;

with q_4 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 4, 'Why do rising interest rates typically hurt existing bond prices?', 'b', 'Existing bonds must fall in price to offer a comparable yield to new, higher-coupon bonds.', 'Bond issuers continue paying stated coupons; it''s the market price, not the coupon, that adjusts.'
  from lessons where slug = 'inflation'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'Bond issuers stop paying interest' from q_4
union all select id, 'b', 'New bonds offer higher coupons, making existing lower-coupon bonds less attractive, so their prices fall' from q_4
union all select id, 'c', 'Bond prices are unrelated to interest rates' from q_4
union all select id, 'd', 'Rising rates always increase existing bond prices' from q_4;

with q_5 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 5, 'Which sector has historically tended to benefit from high inflation due to its link to commodity prices?', 'b', 'Energy revenues are directly tied to oil and gas prices, which often rise during inflationary periods.', 'Utilities and Staples tend to be more defensive, and REIT performance during inflation varies by property type.'
  from lessons where slug = 'inflation'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'Utilities' from q_5
union all select id, 'b', 'Energy' from q_5
union all select id, 'c', 'Consumer Staples' from q_5
union all select id, 'd', 'Real Estate Investment Trusts, in every case' from q_5;

with q_6 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 6, 'What is demand-pull inflation?', 'b', 'Demand-pull inflation occurs when aggregate demand outpaces supply capacity, pushing prices upward.', 'Rising costs describe cost-push inflation instead; demand-pull is a real, commonly observed phenomenon.'
  from lessons where slug = 'inflation'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'Inflation caused by rising production costs like wages or raw materials' from q_6
union all select id, 'b', 'Inflation caused by demand for goods and services exceeding available supply' from q_6
union all select id, 'c', 'Inflation that only happens during recessions' from q_6
union all select id, 'd', 'A type of inflation that never actually occurs' from q_6;

with q_7 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 7, 'Which best describes cost-push inflation?', 'a', 'Cost-push inflation results from rising production costs that businesses pass along in higher prices.', 'Excess demand describes demand-pull inflation; the two mechanisms have distinct causes.'
  from lessons where slug = 'inflation'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'Prices rise because production costs, such as wages or materials, increase and are passed to consumers' from q_7
union all select id, 'b', 'Prices rise purely because consumers want to buy more' from q_7
union all select id, 'c', 'It only affects the bond market' from q_7
union all select id, 'd', 'It is identical to demand-pull inflation' from q_7;

with q_8 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 8, 'Why might unprofitable, high-growth technology stocks be particularly sensitive to inflation and rate hikes?', 'b', 'Growth companies'' value is weighted toward distant future earnings, more sensitive to a higher discount rate.', 'Many such companies do generate revenue and may carry debt; sensitivity comes from the discounting math.'
  from lessons where slug = 'inflation'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'They have no revenue at all' from q_8
union all select id, 'b', 'Their valuations depend heavily on distant future cash flows, discounted more heavily when rates rise' from q_8
union all select id, 'c', 'Technology companies are legally exempt from inflation effects' from q_8
union all select id, 'd', 'They typically carry no debt' from q_8;

with q_9 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 9, 'Which asset class is often cited as a potential inflation hedge?', 'c', 'Real assets often see values or payouts adjust with inflation, offering a partial hedge.', 'Long-term fixed bonds and idle cash tend to lose real purchasing power as inflation rises.'
  from lessons where slug = 'inflation'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'Long-term fixed-rate bonds' from q_9
union all select id, 'b', 'Cash sitting in a non-interest-bearing account' from q_9
union all select id, 'c', 'Real assets like commodities, real estate, or TIPS' from q_9
union all select id, 'd', 'None; nothing can offset inflation' from q_9;

with q_10 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 10, 'What happened to a traditional 60/40 portfolio during the high-inflation, rising-rate environment of 2022?', 'b', 'Both equities and bonds fell simultaneously as rising rates hurt bonds directly while compressing stock valuations.', 'The typical diversification benefit broke down that year, and both asset classes were affected.'
  from lessons where slug = 'inflation'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'Both stocks and bonds rose together, providing excellent diversification' from q_10
union all select id, 'b', 'Stocks and bonds both declined together, reducing the usual diversification benefit' from q_10
union all select id, 'c', 'Bonds became risk-free and rose sharply' from q_10
union all select id, 'd', 'Stocks were completely unaffected by rising rates' from q_10;

-- ===== interest-rates =====
insert into lesson_content (lesson_id, learning_outcomes, concepts, market_insight, key_takeaways, common_mistakes, portfolio_challenge, lesson_summary, xp_reward, coins_reward)
select id, ARRAY['Explain how central banks set benchmark interest rates and why they do so','Describe how changes in interest rates affect borrowing costs for consumers and businesses','Explain why rising rates tend to pressure stock valuations more heavily for growth stocks than value stocks','Explain the inverse relationship between interest rates and bond prices, and the role of duration','Interpret central bank communication described as hawkish or dovish and its typical market impact']::text[], '[{"heading":"How Central Banks Set Interest Rates","explanation":"In the U.S., the FOMC meets roughly eight times a year to set a target range for the federal funds rate, the rate at which banks lend to each other overnight. This benchmark rate influences short-term rates throughout the economy.","example":"If the FOMC raises its target range by 0.25 points to 5.25%-5.50%, banks generally adjust rates on new loans and deposits shortly after, rippling out to mortgages, credit cards, and corporate borrowing."},{"heading":"Rates and Borrowing Costs","explanation":"When the policy rate rises, the cost of capital increases across the economy: mortgages, auto loans, credit cards, and corporate debt all tend to become more expensive, discouraging some spending and investment.","example":"A 30-year mortgage rate rising from roughly 3% to 7% can nearly double the monthly payment on the same loan amount, reducing the pool of buyers who can afford a given home price."},{"heading":"Rates and Stock Valuations","explanation":"A stock''s value is often modeled as the present value of future cash flows, discounted using a rate tied to interest rates. When rates rise, that discount rate rises too, reducing present value more for cash flows further in the future, making high-growth companies more sensitive than mature companies.","example":"If the 10-year Treasury yield rises from 2% to 5%, a high-growth company expected to generate most profits a decade from now may see a much larger valuation decline than a mature, dividend-paying utility."},{"heading":"Rates and Bond Prices: Duration","explanation":"Bond prices and interest rates move inversely. Duration measures how sensitive a bond''s price is to a rate change; longer-maturity bonds generally have higher duration and larger price swings.","example":"A 10-year Treasury bond with duration of roughly 8 might see its price fall by approximately 8% if rates rise 1 percentage point, while a 2-year note would see a far smaller decline."}]'::jsonb, 'This is an illustrative scenario, not live data. Imagine the S&P 500 near 5,800 while the 10-year Treasury yield sits around 4.2%. Suppose the Fed signals it expects to hold rates steady, describing data as too firm to justify cuts, a hawkish stance. Growth-heavy areas might underperform as investors apply a higher discount rate to distant earnings.', ARRAY['Central banks use the benchmark policy rate as their primary tool to influence economic activity','Rate changes flow through to consumer and business borrowing costs, affecting spending and investment','Higher rates raise the discount rate applied to future cash flows, pressuring valuations, especially for growth stocks','Bond prices and interest rates move inversely, with duration measuring the size of that sensitivity','Central bank communication tone, hawkish versus dovish, can move markets even without an actual rate change']::text[], ARRAY['Assuming interest rate changes only affect bonds and not stock valuations','Ignoring duration when comparing the risk of bonds with different maturities','Expecting immediate economic effects from a rate change, when policy works with a lag','Overreacting to a single Fed meeting statement without considering the broader trend in policy','Assuming all stocks are equally sensitive to interest rate changes, when growth and value stocks often react quite differently']::text[], 'In your virtual portfolio, identify one growth-oriented holding and one more mature, steady-cash-flow holding. Write a note on how you''d expect each to react if the 10-year Treasury yield rose a full percentage point over the next few months.', 'Interest rates set by central banks ripple through the economy by changing borrowing costs, and directly influence how stocks and bonds are valued through discounting future cash flows. Growth stocks and long-duration bonds tend to be most sensitive to rate changes.', 50, 20
from lessons where slug = 'interest-rates';

with q_1 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 1, 'Which U.S. institution is primarily responsible for setting the benchmark federal funds rate?', 'b', 'The FOMC meets roughly eight times a year to set the target range for the federal funds rate.', 'The Treasury manages debt and spending, the NYSE is a trading marketplace, and Congress doesn''t set the rate directly.'
  from lessons where slug = 'interest-rates'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'The U.S. Treasury Department' from q_1
union all select id, 'b', 'The Federal Open Market Committee of the Federal Reserve' from q_1
union all select id, 'c', 'The New York Stock Exchange' from q_1
union all select id, 'd', 'Congress, through direct legislation' from q_1;

with q_2 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 2, 'When the Fed raises its target rate, what typically happens to consumer borrowing costs?', 'b', 'Changes in the federal funds rate influence broader borrowing costs across mortgages, loans, and credit cards.', 'Consumer rates typically move with, not against, Fed policy, and don''t stay fixed.'
  from lessons where slug = 'interest-rates'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'They decrease' from q_2
union all select id, 'b', 'They tend to increase, as rates flow through the broader lending market' from q_2
union all select id, 'c', 'They remain completely fixed regardless of Fed policy' from q_2
union all select id, 'd', 'Only credit card rates are affected, never mortgages' from q_2;

with q_3 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 3, 'Why are growth stocks generally more sensitive to rising interest rates than mature stocks?', 'b', 'Higher rates reduce the present value of distant profits more than near-term ones.', 'Growth stocks aren''t tax-exempt or immune to valuation changes; rates affect equity valuations broadly.'
  from lessons where slug = 'interest-rates'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'Growth stocks pay no taxes' from q_3
union all select id, 'b', 'A larger share of a growth company''s value comes from cash flows expected far in the future, discounted more heavily as rates rise' from q_3
union all select id, 'c', 'Growth stocks are immune to valuation changes' from q_3
union all select id, 'd', 'Interest rates only affect bonds, never stocks' from q_3;

with q_4 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 4, 'What is duration in the context of bonds?', 'b', 'Duration estimates how much a bond''s price will move for a given change in interest rates.', 'Duration relates to interest rate sensitivity, not company age, the Fed''s rate, or dollar amounts.'
  from lessons where slug = 'interest-rates'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'The number of years until a company''s founding' from q_4
union all select id, 'b', 'A measure of a bond''s price sensitivity to changes in interest rates' from q_4
union all select id, 'c', 'The interest rate the Fed sets' from q_4
union all select id, 'd', 'The total dollar amount invested in bonds' from q_4;

with q_5 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 5, 'If a 10-year Treasury bond has duration of approximately 8, what happens if rates rise 1 percentage point?', 'b', 'Duration approximates inverse price sensitivity, so a 1-point rate rise implies roughly an 8% price decline.', 'Bond prices move opposite to rates, so a rate increase leads to a decline, unrelated to default risk.'
  from lessons where slug = 'interest-rates'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'The bond''s price would rise by about 8%' from q_5
union all select id, 'b', 'The bond''s price would fall by about 8%' from q_5
union all select id, 'c', 'The bond''s price would stay exactly the same' from q_5
union all select id, 'd', 'The bond would immediately default' from q_5;

with q_6 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 6, 'Which bond would typically be least sensitive to a change in interest rates?', 'b', 'Shorter-maturity bonds have lower duration, meaning smaller price moves for a given rate change.', 'The 30-year, 20-year, and 10-year bonds have longer maturities and higher duration.'
  from lessons where slug = 'interest-rates'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'A 30-year Treasury bond' from q_6
union all select id, 'b', 'A 2-year Treasury note' from q_6
union all select id, 'c', 'A 20-year corporate bond' from q_6
union all select id, 'd', 'A 10-year Treasury bond' from q_6;

with q_7 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 7, 'What does it mean when the Fed''s communication is described as hawkish?', 'b', 'Hawkish language signals prioritizing inflation control, often viewed as a headwind for stock valuations.', 'Dovish, not hawkish, language signals a preference for lower rates; Fed communication is closely watched.'
  from lessons where slug = 'interest-rates'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'The Fed is signaling a preference for looser policy and lower rates' from q_7
union all select id, 'b', 'The Fed is signaling concern about inflation and a bias toward higher rates or tighter policy' from q_7
union all select id, 'c', 'The Fed is discussing an unrelated topic with no market relevance' from q_7
union all select id, 'd', 'It has no effect on markets' from q_7;

with q_8 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 8, 'How do lower interest rates typically affect corporate borrowing and investment?', 'b', 'Lower rates reduce the cost of capital, making borrowing for expansion more attractive.', 'Lower rates reduce, not increase, borrowing costs, and companies still commonly use debt financing.'
  from lessons where slug = 'interest-rates'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'They make borrowing more expensive, discouraging investment' from q_8
union all select id, 'b', 'They make borrowing cheaper, which can encourage business investment and expansion' from q_8
union all select id, 'c', 'They have no impact on corporate decisions' from q_8
union all select id, 'd', 'They eliminate the need for companies to borrow at all' from q_8;

with q_9 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 9, 'Why might rising mortgage rates cool the housing market?', 'b', 'As rates climb, monthly payments increase significantly, pricing out some buyers and slowing sales.', 'Mortgage rates are influenced by the broader rate environment, and higher rates typically pressure housing demand.'
  from lessons where slug = 'interest-rates'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'They have no effect on monthly payments' from q_9
union all select id, 'b', 'Higher rates increase the monthly payment required for the same loan amount, reducing affordability' from q_9
union all select id, 'c', 'Mortgage rates are unrelated to Fed policy' from q_9
union all select id, 'd', 'Housing prices always rise when rates rise' from q_9;

with q_10 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 10, 'How does the relationship between interest rates and bond prices generally work?', 'b', 'Bond prices and interest rates have an inverse relationship.', 'The relationship is not absent, and interest rates affect bond prices directly, in addition to stocks.'
  from lessons where slug = 'interest-rates'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'They move in the same direction' from q_10
union all select id, 'b', 'They move in opposite directions' from q_10
union all select id, 'c', 'There is no relationship' from q_10
union all select id, 'd', 'Only stock prices are affected by interest rates, not bonds' from q_10;

-- ===== portfolio-allocation =====
insert into lesson_content (lesson_id, learning_outcomes, concepts, market_insight, key_takeaways, common_mistakes, portfolio_challenge, lesson_summary, xp_reward, coins_reward)
select id, ARRAY['Define asset allocation and explain why it is considered the primary driver of a portfolio''s risk and return','Compare the typical roles of stocks, bonds, and cash within a portfolio','Explain what rebalancing is and why it matters for maintaining a target risk level','Describe common age- and risk-based allocation frameworks, such as the glide path concept','Evaluate a sample allocation in light of a given risk tolerance and time horizon']::text[], '[{"heading":"Asset Allocation as the Primary Risk/Return Driver","explanation":"Asset allocation refers to how a portfolio is divided among broad categories like stocks, bonds, and cash. Well-known research found that the large majority of variation in portfolio returns over time is explained by this broad asset mix, rather than individual security selection or market timing.","example":"Comparing an 80% stocks/20% bonds portfolio to a 40% stocks/60% bonds portfolio, the 80/20 mix would historically generate higher long-run average returns but far steeper drawdowns during downturns like 2008."},{"heading":"Roles of Stocks, Bonds, and Cash","explanation":"Stocks are generally the primary growth engine, offering higher long-run returns alongside higher volatility. Bonds typically provide income and can act as a partial ballast during stock downturns. Cash offers liquidity and safety but typically earns the lowest long-run real return.","example":"In a 70% stocks/25% bonds/5% cash portfolio, a sharp stock decline might be partially offset by the more stable bond and cash positions, which could provide dry powder for rebalancing."},{"heading":"Rebalancing","explanation":"Over time, different asset classes generate different returns, causing weights to drift from target. Rebalancing sells positions that have grown beyond target and adds to those below target, restoring the intended risk level.","example":"If a target is 60% stocks/40% bonds and stocks push the mix to 68/32, rebalancing would trim stocks and add to bonds to return to 60/40."},{"heading":"Age and Risk-Based Allocation Frameworks","explanation":"Simple heuristics like subtracting age from 100 estimate a stock allocation percentage, reflecting that younger investors have more time to recover from downturns. Target-date funds apply a similar glide path, automatically shifting from stock-heavy to bond-heavy as retirement approaches.","example":"Using the 100-minus-age heuristic, a 25-year-old might land near 75% stocks, while a 60-year-old might land closer to 40%, gradually shifting as retirement nears."}]'::jsonb, 'This is an illustrative scenario, not live data. Suppose the S&P 500 is trading around 5,800 after a strong run. Imagine a hypothetical 10% pullback occurs over a few weeks. A 100% stock portfolio would experience the full decline, while a 60/40 portfolio might see a meaningfully smaller decline if bonds hold steady.', ARRAY['Asset allocation, not individual stock selection, is the primary driver of long-term portfolio risk and return','Stocks provide growth, bonds provide income and partial ballast, and cash provides liquidity and safety','Rebalancing restores a portfolio''s target risk level after market moves cause allocation drift','Age-based heuristics and target-date glide paths offer useful starting points but are not one-size-fits-all rules','Risk tolerance, time horizon, income stability, and personal goals should all inform allocation decisions']::text[], ARRAY['Focusing heavily on picking individual stocks while neglecting the overall asset allocation','Letting a portfolio drift for years without rebalancing back to target weights','Applying an age-based rule rigidly without considering personal risk tolerance or goals','Holding excessive cash for extended periods and losing purchasing power to inflation','Confusing diversification across many stocks with true diversification across asset classes']::text[], 'Set a target allocation for your virtual portfolio based on a risk tolerance and time horizon you choose. After a simulated market move, check how far your actual weights have drifted, then execute a rebalancing trade to bring the portfolio back in line.', 'Asset allocation, the mix of stocks, bonds, and cash, is the single biggest factor shaping long-term investment outcomes. Rebalancing keeps a portfolio aligned with its intended risk level, and age- or risk-based frameworks offer useful starting points to adapt to personal circumstances.', 50, 20
from lessons where slug = 'portfolio-allocation';

with q_1 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 1, 'According to well-known portfolio research, what is the primary driver of a portfolio''s long-term return variability?', 'c', 'Research found the broad allocation among asset classes explains the large majority of return variation.', 'Stock picking, timing, and choice of brokerage play a much smaller role than the overall asset mix.'
  from lessons where slug = 'portfolio-allocation'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'Individual stock picking' from q_1
union all select id, 'b', 'Market timing decisions' from q_1
union all select id, 'c', 'Asset allocation, the mix of stocks, bonds, cash, and other categories' from q_1
union all select id, 'd', 'The specific brokerage used' from q_1;

with q_2 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 2, 'What primary role do bonds typically play in a diversified portfolio?', 'b', 'Bonds provide steadier income and can cushion a portfolio during equity downturns.', 'Bonds aren''t for speculative gains, don''t guarantee against losses, and are typically held alongside stocks.'
  from lessons where slug = 'portfolio-allocation'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'Maximizing short-term speculative gains' from q_2
union all select id, 'b', 'Providing income and acting as a partial ballast against stock volatility' from q_2
union all select id, 'c', 'Guaranteeing the portfolio never loses value' from q_2
union all select id, 'd', 'Eliminating the need for any stocks at all' from q_2;

with q_3 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 3, 'What is rebalancing in portfolio management?', 'b', 'Rebalancing trims overweight positions and adds to underweight ones, restoring the portfolio''s risk profile.', 'Rebalancing is disciplined and rules-based, not random or a day-trading tactic.'
  from lessons where slug = 'portfolio-allocation'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'Randomly buying and selling assets' from q_3
union all select id, 'b', 'Periodically adjusting holdings back toward a target allocation after market movements cause drift' from q_3
union all select id, 'c', 'Withdrawing all invested money each year' from q_3
union all select id, 'd', 'Only something day traders do' from q_3;

with q_4 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 4, 'If a 60/40 target drifts to 70/30 after a strong stock year, what does rebalancing involve?', 'a', 'Rebalancing trims the stock overweight and reallocates to bonds, restoring target weights.', 'Eliminating bonds or increasing the overweight moves further from the target, not back toward it.'
  from lessons where slug = 'portfolio-allocation'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'Selling some stocks and buying bonds to move back toward 60/40' from q_4
union all select id, 'b', 'Selling all bonds entirely' from q_4
union all select id, 'c', 'Buying more stocks to reach 80/20' from q_4
union all select id, 'd', 'Doing nothing, since drift doesn''t matter' from q_4;

with q_5 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 5, 'What is the general idea behind the 100-minus-age allocation heuristic?', 'b', 'The heuristic reflects that younger investors typically have a longer time horizon to recover from downturns.', 'The rule suggests the opposite for younger investors, and it''s meant as a starting point across ages.'
  from lessons where slug = 'portfolio-allocation'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'Younger investors should hold more bonds because they have less time' from q_5
union all select id, 'b', 'A rough guide suggesting younger investors can hold more in stocks, decreasing as they age' from q_5
union all select id, 'c', 'It says all investors should hold exactly 100% stocks' from q_5
union all select id, 'd', 'It applies only to retirees' from q_5;

with q_6 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 6, 'What is a target-date fund''s glide path?', 'b', 'Target-date funds automatically become more conservative over time as the target date nears.', 'These funds are designed to change allocation over time, not stay fixed, and don''t guarantee returns.'
  from lessons where slug = 'portfolio-allocation'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'A fixed allocation that never changes over time' from q_6
union all select id, 'b', 'A gradual shift in asset allocation, typically from more stocks to more bonds, as the target date approaches' from q_6
union all select id, 'c', 'A guarantee of a specific investment return' from q_6
union all select id, 'd', 'A tool only used for short-term trading' from q_6;

with q_7 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 7, 'Besides age, what other factors should influence asset allocation decisions?', 'b', 'A sound allocation weighs personal risk tolerance, time horizon, income stability, and goals, not age alone.', 'Unrelated factors like day of the week or app appearance have no bearing on appropriate allocation.'
  from lessons where slug = 'portfolio-allocation'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'Only the current day of the week' from q_7
union all select id, 'b', 'Risk tolerance, time horizon, income stability, and specific financial goals' from q_7
union all select id, 'c', 'Nothing else matters besides age' from q_7
union all select id, 'd', 'The visual design of the investment app' from q_7;

with q_8 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 8, 'Why might holding some cash be useful despite its low expected return?', 'b', 'Cash offers immediate liquidity, letting investors cover near-term needs without forced selling during a downturn.', 'Cash has the lowest long-term expected return and doesn''t outperform stocks in rising markets.'
  from lessons where slug = 'portfolio-allocation'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'Cash guarantees the highest long-term returns' from q_8
union all select id, 'b', 'Cash provides liquidity for near-term needs without needing to sell other assets at a loss' from q_8
union all select id, 'c', 'Cash always beats stocks during bull markets' from q_8
union all select id, 'd', 'There is never a reason to hold cash' from q_8;

with q_9 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 9, 'A younger investor with a long time horizon would typically be expected to tolerate what regarding allocation, compared to someone nearing retirement?', 'b', 'A longer time horizon generally supports a higher allocation to stocks since there''s more time to ride out volatility.', 'Time horizon typically calls for different, not identical, allocations, and there''s no fixed starting age rule.'
  from lessons where slug = 'portfolio-allocation'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'Less risk and lower stock exposure than the retiree' from q_9
union all select id, 'b', 'More risk and potentially higher stock exposure, given more time to recover from downturns' from q_9
union all select id, 'c', 'The exact same allocation regardless of time horizon' from q_9
union all select id, 'd', 'No stock exposure at all until a specific fixed age' from q_9;

with q_10 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 10, 'What is a potential downside of failing to rebalance a portfolio over many years?', 'a', 'Without rebalancing, strong performance in one asset class can unintentionally increase or decrease overall risk.', 'Portfolios don''t self-correct to target weights, and skipping rebalancing can leave a risk profile that no longer matches goals.'
  from lessons where slug = 'portfolio-allocation'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'The portfolio might drift into an allocation with more or less risk than originally intended' from q_10
union all select id, 'b', 'The portfolio will automatically match the target allocation forever' from q_10
union all select id, 'c', 'Fees will disappear entirely' from q_10
union all select id, 'd', 'There is no downside; rebalancing is unnecessary' from q_10;

-- ===== fundamental-analysis =====
insert into lesson_content (lesson_id, learning_outcomes, concepts, market_insight, key_takeaways, common_mistakes, portfolio_challenge, lesson_summary, xp_reward, coins_reward)
select id, ARRAY['Distinguish between a stock''s market price and its estimated intrinsic value.','Apply a basic discounted cash flow framework to reason about what a company might be worth.','Identify the different types of economic moats that protect a company''s long-term profitability.','Evaluate management quality through capital allocation decisions and incentive alignment.','Assess a company''s competitive position within its industry structure.']::text[], '[{"heading":"Intrinsic Value and the Margin of Safety","explanation":"Intrinsic value is an estimate of what a business is actually worth based on the cash it can generate over its lifetime, discounted back to today''s dollars, as distinct from its market price, which reflects whatever investors are collectively willing to pay right now. The most common framework is the discounted cash flow (DCF) model: project future free cash flows, then discount them back to present value using a discount rate reflecting risk. Because every input is an assumption, DCF outputs are best treated as a range. Value investors build in a margin of safety: they only buy when the market price sits meaningfully below their estimate of intrinsic value.","example":"Suppose an analyst estimates a mature software company will generate $2 billion in free cash flow next year, growing 6% annually, discounted at 9% with 3% terminal growth. The resulting DCF might suggest an equity value of roughly $58 billion. If the market cap is $42 billion, the stock trades at roughly a 27% discount to the estimate, a potential margin of safety."},{"heading":"Economic Moats - Durable Competitive Advantage","explanation":"An economic moat is a structural feature that lets a company defend its profits from competitors over long periods. Types include network effects, switching costs, intangible assets (brands, patents), cost advantages, and efficient scale. The width of a moat matters as much as its existence. Analysts look for evidence of a moat in sustained high returns on invested capital (ROIC) relative to the cost of capital, not just a good story.","example":"A dominant cloud storage platform used by thousands of corporate IT departments illustrates switching costs: migrating employees and workflows to a competitor could take years, so the vendor can raise prices modestly with limited attrition. A trendy consumer gadget maker with no patents or brand loyalty is far more likely to see high margins competed away within a few product cycles."},{"heading":"Management Quality and Capital Allocation","explanation":"Even a business with a strong moat can be undermined by poor capital allocation. There are five broad uses of capital: reinvesting in the core business, acquisitions, paying down debt, dividends, and buybacks. Skilled management deploys each dollar toward the highest risk-adjusted return. Useful signals include a multi-year track record of ROIC above cost of capital, candid shareholder communication, insider ownership, and disciplined M&A.","example":"Two retailers each generate $500 million in annual free cash flow. Retailer A repurchases undervalued shares and pays down high-cost debt. Retailer B acquires an unrelated business at a rich valuation, then writes down much of the purchase price two years later after it underperforms."},{"heading":"Industry Structure and Competitive Position","explanation":"A company''s fundamentals cannot be assessed in isolation from its industry. A useful lens, adapted from Porter''s five forces, asks about supplier power, customer power, ease of entry, substitute products, and rivalry intensity. Industries with high fixed costs, undifferentiated products, and low switching costs tend to have structurally thin margins regardless of management quality.","example":"A regional airline operates in an industry with intense price competition and no pricing power, with average operating margins often in the low single digits. An insulin pump maker with patents and regulatory barriers supports operating margins several multiples higher, even with similar revenue growth."}]'::jsonb, 'With the S&P 500 hovering near 5,800, the index''s forward P/E sits modestly above its 10-year average, driven largely by mega-cap technology companies trading at premium multiples on the strength of wide moats and high ROIC, while more cyclical sectors trade at more modest multiples reflecting thinner margins. This is illustrative, not a live data feed: fundamental analysis is most useful applied company by company rather than to ''the market'' as a monolith.', ARRAY['Intrinsic value is an estimate of what a business is worth from its future cash flows - it can diverge from market price for extended periods.','A margin of safety, buying below your estimate of intrinsic value, helps cushion against errors in your own assumptions.','Economic moats explain why some companies sustain high returns on capital for decades.','Management quality shows up in disciplined capital allocation and returns on invested capital.','Industry structure sets a ceiling and a floor on how profitable even well-run companies can be.']::text[], ARRAY['Treating a single DCF output as a precise number rather than a range built on assumptions.','Confusing a good story or popular brand with an actual, measurable competitive moat.','Ignoring industry structure and assuming a company''s margins are purely a function of management skill.','Assuming past growth rates will persist indefinitely when projecting future cash flows.','Overlooking capital allocation history - how a company deploys cash matters as much as how much it generates.']::text[], 'Using your virtual portfolio, pick one holding and write a one-page fundamental case for it: estimate its rough intrinsic value using simple DCF assumptions, identify which type of economic moat it has, and note one industry-structure factor that could help or hurt its margins over the next five years.', 'Fundamental analysis is the discipline of estimating what a business is actually worth through its cash flows, competitive moat, management''s capital allocation, and industry structure, rather than reacting to what the market currently says it''s worth.', 50, 20
from lessons where slug = 'fundamental-analysis';

with q_1 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 1, 'What does ''intrinsic value'' refer to in fundamental analysis?', 'b', 'Intrinsic value is an estimate of a business''s worth derived from expected future cash flows discounted to the present.', 'Market price, book value, and historical averages don''t necessarily reflect what a business is fundamentally worth.'
  from lessons where slug = 'fundamental-analysis'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'The current trading price of a stock on an exchange' from q_1
union all select id, 'b', 'An estimate of what a business is worth based on its future cash flows' from q_1
union all select id, 'c', 'The book value listed on a company''s balance sheet' from q_1
union all select id, 'd', 'The average price a stock has traded at over the past year' from q_1;

with q_2 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 2, 'In a DCF model, why are future cash flows discounted rather than simply summed?', 'b', 'Discounting reflects the time value of money and risk - future dollars are worth less today.', 'Discounting is a valuation adjustment for time and risk, not a tax rule or accounting mandate.'
  from lessons where slug = 'fundamental-analysis'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'Because taxes reduce all future income to zero over time' from q_2
union all select id, 'b', 'Because money received in the future is worth less than the same amount received today' from q_2
union all select id, 'c', 'Because companies are required by accounting rules to discount all projections' from q_2
union all select id, 'd', 'Because discounting eliminates the need to estimate growth rates' from q_2;

with q_3 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 3, 'What is a ''margin of safety'' in value investing?', 'b', 'A margin of safety means buying at a discount to estimated intrinsic value as a buffer against errors.', 'Cash allocation and broker margin rules are unrelated to the valuation concept of margin of safety.'
  from lessons where slug = 'fundamental-analysis'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'The percentage of a portfolio held in cash' from q_3
union all select id, 'b', 'Buying a stock only when its price is meaningfully below your estimate of intrinsic value' from q_3
union all select id, 'c', 'A guarantee that a stock will not decline in price' from q_3
union all select id, 'd', 'The maximum loss a broker will allow on a margin account' from q_3;

with q_4 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 4, 'Which of the following best describes a ''switching cost'' moat?', 'b', 'Switching costs let incumbents retain customers and exercise some pricing power.', 'Share price accessibility, business model changes, and exchange listings are unrelated to a customer''s switching cost.'
  from lessons where slug = 'fundamental-analysis'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'The stock''s price is too high for most retail investors to switch into it' from q_4
union all select id, 'b', 'Customers face significant expense, risk, or inconvenience in moving to a competitor''s product' from q_4
union all select id, 'c', 'The company has switched its business model recently to improve margins' from q_4
union all select id, 'd', 'A stock''s trading volume switches between exchanges' from q_4;

with q_5 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 5, 'A company consistently earns ROIC well above its cost of capital for over a decade. What does this suggest?', 'b', 'Sustained ROIC above cost of capital over many years is a hallmark of a genuine economic moat.', 'High sustained ROIC says nothing about accounting integrity, tax status, or future stock price.'
  from lessons where slug = 'fundamental-analysis'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'The company is likely overstating its revenue' from q_5
union all select id, 'b', 'The company likely benefits from some form of durable competitive advantage' from q_5
union all select id, 'c', 'The company''s stock is guaranteed to keep rising' from q_5
union all select id, 'd', 'The company pays no corporate taxes' from q_5;

with q_6 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 6, 'Which of the following is an example of poor capital allocation by management?', 'c', 'Overpaying for an unrelated acquisition is a common way management destroys shareholder value.', 'Buying back undervalued shares, reducing costly debt, and reinvesting in high-return operations are disciplined uses of capital.'
  from lessons where slug = 'fundamental-analysis'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'Repurchasing shares when they are trading well below estimated intrinsic value' from q_6
union all select id, 'b', 'Paying down high-interest debt ahead of schedule' from q_6
union all select id, 'c', 'Acquiring an unrelated business at a rich valuation with no clear strategic fit' from q_6
union all select id, 'd', 'Reinvesting in a core product line with high returns on invested capital' from q_6;

with q_7 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 7, 'Using a Porter''s five forces-style lens, which factor would most likely compress an industry''s margins?', 'c', 'Easy switching between many similar competitors intensifies rivalry and erodes pricing power.', 'High entry barriers, brand loyalty, and patent protection all tend to support margins rather than erode them.'
  from lessons where slug = 'fundamental-analysis'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'High barriers to entry for new competitors' from q_7
union all select id, 'b', 'Strong brand loyalty across the industry' from q_7
union all select id, 'c', 'Low switching costs combined with many similar competitors' from q_7
union all select id, 'd', 'Patent protection lasting many years' from q_7;

with q_8 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 8, 'Why might two companies with identical revenue growth have very different profit margins?', 'b', 'Margins depend heavily on industry structure, which can vary widely even with matching growth rates.', 'Revenue growth and margins are distinct metrics, and margins aren''t dictated by regulation alone.'
  from lessons where slug = 'fundamental-analysis'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'Revenue growth always determines profit margins directly' from q_8
union all select id, 'b', 'Industry structure and competitive position can differ significantly even with similar growth rates' from q_8
union all select id, 'c', 'Profit margins are set entirely by government regulation' from q_8
union all select id, 'd', 'Companies with identical growth rates must have identical margins by definition' from q_8;

with q_9 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 9, 'What is a key limitation of DCF valuation?', 'b', 'Small changes in assumed inputs can swing the valuation significantly, so DCF is best treated as a range.', 'DCF applies broadly regardless of dividend policy, and it doesn''t automatically account for qualitative factors.'
  from lessons where slug = 'fundamental-analysis'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'It cannot be used for any publicly traded company' from q_9
union all select id, 'b', 'Its output is highly sensitive to assumptions like growth rate and discount rate, so it is best treated as a range' from q_9
union all select id, 'c', 'It only works for companies that pay dividends' from q_9
union all select id, 'd', 'It automatically adjusts for changes in management quality' from q_9;

with q_10 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 10, 'A stock falls 20% in a broad sell-off while the company''s cash flows and moat appear unchanged. What does fundamental analysis suggest?', 'b', 'If fundamentals are unchanged, a price decline may widen the gap between price and intrinsic value.', 'Intrinsic value is tied to fundamentals, not automatically to price, and fundamental analysis remains highly relevant during volatility.'
  from lessons where slug = 'fundamental-analysis'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'The company''s intrinsic value has automatically fallen by the same 20%' from q_10
union all select id, 'b', 'The gap between market price and intrinsic value may have widened, worth investigating further' from q_10
union all select id, 'c', 'The stock should be sold immediately to avoid further losses' from q_10
union all select id, 'd', 'Fundamental analysis is irrelevant during market sell-offs' from q_10;

-- ===== technical-analysis =====
insert into lesson_content (lesson_id, learning_outcomes, concepts, market_insight, key_takeaways, common_mistakes, portfolio_challenge, lesson_summary, xp_reward, coins_reward)
select id, ARRAY['Explain the core philosophy behind technical analysis and how it differs from fundamental analysis.','Identify support and resistance levels and basic chart patterns on a price chart.','Interpret moving averages and crossovers to gauge trend direction.','Use momentum indicators like RSI to assess overbought and oversold conditions.','Recognize the role of trading volume in confirming or questioning a price move.']::text[], '[{"heading":"Support, Resistance, and Trend","explanation":"Technical analysis studies price and volume patterns, operating on the premise that historical price behavior reflects market psychology that tends to repeat. Support is a price level where buying interest has historically stopped a decline; resistance is where selling pressure has capped advances. When price breaks through resistance on strong volume, technicians often expect that level to become new support.","example":"A stock has bounced off $80 three times over six months. If it later breaks below $80 on heavy volume, dropping to $74, that same $80 level often becomes resistance if the stock rallies back toward it."},{"heading":"Moving Averages and Trend Confirmation","explanation":"A moving average smooths day-to-day price noise by averaging price over a window, commonly 50 or 200 days. A golden cross occurs when a shorter moving average crosses above a longer one, often interpreted as bullish; a death cross is the reverse. Moving averages are lagging indicators, confirming a trend rather than predicting one.","example":"A stock''s 50-day moving average has been below its 200-day average during a decline. If the 50-day rises above the 200-day, technicians label this a golden cross, though by then the price has often already risen meaningfully."},{"heading":"Momentum - The Relative Strength Index (RSI)","explanation":"RSI measures momentum on a scale of 0-100 based on recent gains versus losses, commonly over 14 days. Above 70 is considered overbought; below 30 is oversold. RSI is not standalone; strong trends can keep RSI extended for a long time, so technicians often look for divergence as a more meaningful signal.","example":"A stock rallies sharply, RSI climbs to 78, overbought. The stock continues climbing for two more weeks with RSI between 72-80, showing overbought conditions can persist far longer than the label suggests."},{"heading":"Volume as Confirmation","explanation":"Volume is the number of shares traded, used to judge whether a price move reflects broad conviction or thin participation. A breakout on unusually high volume is more trustworthy than the same breakout on light volume. Declining volume on successive new highs can indicate weakening conviction.","example":"Stock A breaks above $50 resistance on triple its average volume; Stock B breaks above $50 on volume 40% below average. Technicians treat Stock A''s breakout as more credible."}]'::jsonb, 'With the S&P 500 trading near 5,800, an illustrative chart might show the index above both its 50-day and 200-day moving averages, a configuration generally described as a healthy uptrend, with 14-day RSI around 62, comfortably below overbought. This is a hypothetical snapshot for illustration, not live data.', ARRAY['Technical analysis studies price and volume patterns rather than a company''s financial fundamentals.','Support and resistance levels reflect the collective memory and psychology of past buyers and sellers.','Moving averages smooth price data to reveal trend direction but are inherently lagging indicators.','RSI measures momentum and flags overbought/oversold conditions, but strong trends can stay extended longer than expected.','Volume helps confirm whether a price move reflects genuine conviction or thin, unreliable participation.']::text[], ARRAY['Treating a single indicator like RSI as a standalone buy or sell signal.','Ignoring volume when evaluating whether a breakout or breakdown is likely to hold.','Assuming a moving average crossover predicts a new trend rather than confirming one already underway.','Applying rigid support/resistance levels without acknowledging they are probabilistic tendencies.','Using technical analysis in isolation on a fundamentally weak company.']::text[], 'Pull up a price chart for one holding in your virtual portfolio and identify a support level, a resistance level, whether its 50-day moving average is above or below its 200-day, and its approximate RSI. Compare that to what you know about the company''s fundamentals.', 'Technical analysis reads price, trend, momentum, and volume as a window into market psychology, offering a complementary lens to fundamental analysis. No single indicator is reliable on its own.', 50, 20
from lessons where slug = 'technical-analysis';

with q_1 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 1, 'What is the core philosophy underlying technical analysis?', 'b', 'Technical analysis rests on the idea that price and volume patterns capture recurring market psychology.', 'Technical analysis sets aside financial statements and does not assume pure randomness or rely on insider activity.'
  from lessons where slug = 'technical-analysis'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'A company''s financial statements are the only reliable input for valuation' from q_1
union all select id, 'b', 'Historical price and volume patterns reflect market psychology that tends to repeat' from q_1
union all select id, 'c', 'Stock prices move completely randomly and cannot be studied' from q_1
union all select id, 'd', 'Only insider trading activity determines short-term price moves' from q_1;

with q_2 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 2, 'What does a ''support level'' represent on a price chart?', 'a', 'Support is a zone where historical buying pressure has repeatedly stopped declines.', 'Support is not an all-time high, a regulatory floor, or an analyst target.'
  from lessons where slug = 'technical-analysis'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'A price level where buying interest has historically been strong enough to halt declines' from q_2
union all select id, 'b', 'The highest price a stock has ever reached' from q_2
union all select id, 'c', 'A regulatory floor price set by an exchange' from q_2
union all select id, 'd', 'The average analyst price target for a stock' from q_2;

with q_3 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 3, 'What happens when a price decisively breaks through resistance on strong volume?', 'b', 'A convincing breakout on strong volume is commonly expected to flip resistance into new support.', 'A breakout has no bearing on delisting, trading halts, or fundamentals.'
  from lessons where slug = 'technical-analysis'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'The stock is automatically delisted' from q_3
union all select id, 'b', 'That former resistance level often becomes a new support level' from q_3
union all select id, 'c', 'Trading in the stock is halted for the day' from q_3
union all select id, 'd', 'The company''s fundamentals are considered to have improved' from q_3;

with q_4 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 4, 'What is a key difference between a simple moving average (SMA) and an exponential moving average (EMA)?', 'b', 'EMA weights recent data more heavily, making it more responsive than SMA.', 'Both types apply across asset classes and are calculated from price alone, not volume.'
  from lessons where slug = 'technical-analysis'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'SMA can only be calculated for bonds, while EMA is for stocks' from q_4
union all select id, 'b', 'EMA weights recent prices more heavily, so it reacts faster to new price changes' from q_4
union all select id, 'c', 'SMA uses volume data while EMA ignores volume entirely' from q_4
union all select id, 'd', 'There is no meaningful difference between the two' from q_4;

with q_5 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 5, 'What is a ''golden cross''?', 'b', 'A golden cross occurs when a shorter moving average crosses above a longer one, often seen as bullish.', 'All-time highs, dividend initiations, and volume spikes are distinct, unrelated events.'
  from lessons where slug = 'technical-analysis'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'When a stock''s price exceeds its all-time high for the first time' from q_5
union all select id, 'b', 'When a shorter-term moving average crosses above a longer-term moving average' from q_5
union all select id, 'c', 'When a stock pays its first-ever dividend' from q_5
union all select id, 'd', 'When trading volume triples in a single session' from q_5;

with q_6 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 6, 'Why are moving averages considered ''lagging'' indicators?', 'b', 'Because moving averages use historical prices, any signal occurs after the trend has already started shifting.', 'Moving averages update continuously and are routinely plotted, with no connection to earnings predictions.'
  from lessons where slug = 'technical-analysis'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'They are only updated once per year' from q_6
union all select id, 'b', 'They are calculated from past price data, so they confirm trends after they have already begun' from q_6
union all select id, 'c', 'They cannot be plotted on a price chart' from q_6
union all select id, 'd', 'They predict future earnings reports' from q_6;

with q_7 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 7, 'What does an RSI reading above 70 conventionally suggest?', 'b', 'RSI above roughly 70 is conventionally interpreted as overbought.', 'RSI is a price-derived momentum measure unrelated to delisting, dividends, or volume levels.'
  from lessons where slug = 'technical-analysis'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'The stock is likely to be delisted soon' from q_7
union all select id, 'b', 'The stock may be overbought and the recent rally could be overextended' from q_7
union all select id, 'c', 'The company''s dividend is about to be cut' from q_7
union all select id, 'd', 'The stock has no trading volume' from q_7;

with q_8 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 8, 'Why can a strong uptrend keep RSI in overbought territory for an extended period?', 'b', 'In a powerful uptrend, gains can consistently outpace losses, keeping RSI elevated longer than expected.', 'RSI recalculates with each new price bar and reflects genuine sustained momentum, not a calculation flaw.'
  from lessons where slug = 'technical-analysis'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'Because RSI recalculates only once a year' from q_8
union all select id, 'b', 'Because strong sustained buying pressure can keep gains outpacing losses well beyond typical thresholds' from q_8
union all select id, 'c', 'Because overbought readings are always calculation errors' from q_8
union all select id, 'd', 'Because RSI is not affected by price at all' from q_8;

with q_9 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 9, 'Why do technicians pay attention to volume during a breakout above resistance?', 'a', 'High volume during a breakout suggests broad, credible participation in the move.', 'Volume reflects trading activity, not earnings, and thin-volume breakouts are viewed as less reliable.'
  from lessons where slug = 'technical-analysis'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'Higher volume during a breakout suggests broader participation and conviction behind the move' from q_9
union all select id, 'b', 'Volume determines a company''s quarterly earnings' from q_9
union all select id, 'c', 'Low volume breakouts are always more reliable than high volume ones' from q_9
union all select id, 'd', 'Volume has no relevance to technical analysis' from q_9;

with q_10 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 10, 'A stock hits new highs over several weeks, but volume on each rally is progressively declining. What might a technician infer?', 'b', 'Declining volume on new highs can signal weakening conviction behind the trend.', 'No pattern guarantees future direction, and volume trends say nothing about fundamentals or dividends.'
  from lessons where slug = 'technical-analysis'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'The uptrend is guaranteed to continue indefinitely' from q_10
union all select id, 'b', 'Conviction behind the rally may be weakening even though price is still rising' from q_10
union all select id, 'c', 'The company''s fundamentals have automatically improved' from q_10
union all select id, 'd', 'The stock''s dividend will definitely increase' from q_10;

-- ===== behavioral-finance =====
insert into lesson_content (lesson_id, learning_outcomes, concepts, market_insight, key_takeaways, common_mistakes, portfolio_challenge, lesson_summary, xp_reward, coins_reward)
select id, ARRAY['Explain how loss aversion causes investors to weigh losses more heavily than equivalent gains.','Recognize herd mentality and how it contributes to bubbles and panics.','Identify overconfidence bias and its effect on trading frequency and risk-taking.','Distinguish recency bias and confirmation bias and how each distorts investment judgment.','Apply awareness of these biases to build more disciplined, rules-based investing habits.']::text[], '[{"heading":"Loss Aversion","explanation":"Loss aversion, a cornerstone of prospect theory from Kahneman and Tversky, describes how losses feel roughly twice as psychologically painful as equivalent gains feel pleasurable. In investing, this shows up as holding losing positions too long hoping to break even (the disposition effect), or selling winners too early out of fear of regret.","example":"An investor buys a stock at $100 with a thesis that earnings will double in five years. The stock falls to $60 due to a temporary slowdown, and the thesis is intact. A loss-averse investor may refuse to sell out of hope, or panic-sell right before a rebound to $95."},{"heading":"Herd Mentality","explanation":"Herd mentality is following the actions of a larger group even when it contradicts independent analysis, amplified by social proof and the discomfort of being an outlier. It is a key ingredient in both speculative bubbles and panics.","example":"An investor sees a group of small companies triple in three months with no fundamental justification, and buys in anyway reasoning others can''t be wrong. When sentiment shifts and the group falls 70%, the investor is left holding positions bought on momentum alone."},{"heading":"Overconfidence Bias","explanation":"Overconfidence bias is overestimating the accuracy of one''s own judgment. It commonly manifests as excessive trading (frequent traders tend to underperform), excessive concentration, and underestimating the role luck played in past successes.","example":"An investor picks three stocks that each rise 40% in a year, riding a sector-wide rally, and concludes their picking ability is exceptional. Convinced, they double their position sizes, and when the sector reverses, the loss is far larger than with measured sizing."},{"heading":"Recency Bias and Confirmation Bias","explanation":"Recency bias overweights recent events, assuming they will continue. Confirmation bias seeks out information supporting existing beliefs while dismissing contradicting evidence. The two frequently reinforce each other in a feedback loop.","example":"After a stock rallies for six quarters, an investor is convinced it''s a sure thing and dismisses a research report warning of slowing growth. Six months later the slowdown materializes and the stock falls sharply."}]'::jsonb, 'Consider a hypothetical stretch where the S&P 500 climbs from roughly 5,400 to 5,800 over several months with unusually low volatility - conditions where recency bias and herd mentality compound: rising prices attract more buyers, and cautionary commentary gets less attention than bullish takes. This is illustrative, not a live market call.', ARRAY['Loss aversion makes losses feel roughly twice as painful as equivalent gains, which can distort selling and holding decisions.','Herd mentality can inflate bubbles and deepen panics, often disconnecting price from underlying fundamentals.','Overconfidence bias leads to excessive trading and concentration, frequently mistaking luck for skill.','Recency bias and confirmation bias reinforce each other, anchoring expectations to recent trends while filtering out contrary evidence.','Awareness of a bias does not eliminate it - durable improvement usually requires pre-committed rules.']::text[], ARRAY['Holding losing positions indefinitely, hoping to get back to even, rather than reassessing the original thesis.','Buying into an investment primarily because everyone else is, without independent analysis.','Increasing position sizes after a string of wins without acknowledging the role luck may have played.','Seeking out only information that confirms an existing belief about a holding.','Assuming recent market conditions will simply continue indefinitely.']::text[], 'Review your virtual portfolio''s transaction history and identify one decision that may have been influenced by a bias covered in this lesson. Write two to three sentences on what a bias-aware version of that decision might have looked like.', 'Behavioral finance shows that investors are not the purely rational calculators classical theory once assumed. Building awareness of these biases and designing rules-based habits is one of the most practical edges an individual investor can develop.', 50, 20
from lessons where slug = 'behavioral-finance';

with q_1 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 1, 'According to prospect theory, how does the pain of a loss typically compare to the pleasure of an equivalent gain?', 'b', 'Prospect theory found losses are typically felt roughly twice as intensely as equivalent gains.', 'The asymmetry found was not equal weighting, and gains are felt less intensely than equivalent losses, not more.'
  from lessons where slug = 'behavioral-finance'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'They are felt with roughly equal intensity' from q_1
union all select id, 'b', 'Losses are typically felt more intensely than equivalent gains' from q_1
union all select id, 'c', 'Gains are always felt more intensely than losses' from q_1
union all select id, 'd', 'Neither losses nor gains produce any measurable emotional response' from q_1;

with q_2 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 2, 'What is the ''disposition effect''?', 'b', 'The disposition effect describes holding losers too long while selling winners early, both driven by loss aversion.', 'Diversification, dividend investing, and scheduled rebalancing are deliberate strategies, not this emotional asymmetry.'
  from lessons where slug = 'behavioral-finance'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'The tendency to diversify a portfolio evenly across sectors' from q_2
union all select id, 'b', 'The tendency to hold losing positions too long while selling winning positions too early' from q_2
union all select id, 'c', 'The tendency to only invest in companies with strong dividends' from q_2
union all select id, 'd', 'The tendency to rebalance a portfolio on a fixed schedule' from q_2;

with q_3 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 3, 'What role does ''social proof'' play in herd mentality?', 'b', 'Social proof leads people to interpret crowd behavior as a signal worth following.', 'Social proof affects individuals and institutions alike, and following the crowd guarantees nothing.'
  from lessons where slug = 'behavioral-finance'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'It has no effect on investment decisions' from q_3
union all select id, 'b', 'It leads investors to assume that widespread buying or selling by others reflects valuable information' from q_3
union all select id, 'c', 'It only affects institutional investors, never individuals' from q_3
union all select id, 'd', 'It guarantees that the crowd''s decision is correct' from q_3;

with q_4 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 4, 'What has research on retail brokerage accounts generally found about frequent traders?', 'b', 'Studies have found the most frequent traders tend to underperform less frequent traders.', 'Evidence points the opposite direction from outperformance, and frequency isn''t linked to diversification.'
  from lessons where slug = 'behavioral-finance'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'They consistently outperform investors who trade less often' from q_4
union all select id, 'b', 'They tend to underperform investors who trade less frequently, largely due to costs and poor timing' from q_4
union all select id, 'c', 'Trading frequency has no relationship to investment returns' from q_4
union all select id, 'd', 'They always hold more diversified portfolios' from q_4;

with q_5 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 5, 'What is the ''illusion of control'' as it relates to overconfidence bias?', 'a', 'The illusion of control describes a false belief that more activity gives greater command over unpredictable outcomes.', 'This is a psychological bias, not a performance guarantee, trading regulation, or tax provision.'
  from lessons where slug = 'behavioral-finance'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'A false sense that more monitoring or trading activity increases control over largely unpredictable market outcomes' from q_5
union all select id, 'b', 'A guarantee that active investors always beat passive ones' from q_5
union all select id, 'c', 'A regulatory rule limiting how often investors can trade' from q_5
union all select id, 'd', 'A tax benefit available only to frequent traders' from q_5;

with q_6 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 6, 'An investor attributes three successful picks entirely to skill, ignoring a broad sector rally that lifted every stock. This illustrates which bias?', 'b', 'Attributing success to personal skill while discounting broader market conditions is a classic overconfidence pattern.', 'This scenario centers on misjudging the source of success, unrelated to loss aversion, tax-loss harvesting, or diversification.'
  from lessons where slug = 'behavioral-finance'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'Loss aversion' from q_6
union all select id, 'b', 'Overconfidence bias' from q_6
union all select id, 'c', 'Tax-loss harvesting' from q_6
union all select id, 'd', 'Diversification bias' from q_6;

with q_7 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 7, 'What does ''recency bias'' cause investors to do?', 'b', 'Recency bias causes investors to place excessive weight on recent events or trends.', 'Recency bias is about overweighting the recent past, not ignoring it, with no built-in effect on diversification or trading frequency.'
  from lessons where slug = 'behavioral-finance'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'Ignore all recent news and rely solely on decade-old data' from q_7
union all select id, 'b', 'Overweight recent events and assume recent trends will continue' from q_7
union all select id, 'c', 'Automatically diversify across more asset classes' from q_7
union all select id, 'd', 'Reduce trading frequency during volatile periods' from q_7;

with q_8 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 8, 'How does confirmation bias typically affect an investor evaluating a stock they already own?', 'b', 'Confirmation bias leads investors to favor information aligning with existing beliefs while discounting contrary evidence.', 'Confirmation bias distorts weighing of new information rather than treating it equally, and affects individuals and professionals alike.'
  from lessons where slug = 'behavioral-finance'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'It leads them to weigh all new information completely equally, regardless of source' from q_8
union all select id, 'b', 'It leads them to seek out and emphasize information that supports their existing belief while dismissing contradicting evidence' from q_8
union all select id, 'c', 'It has no measurable effect on investment research' from q_8
union all select id, 'd', 'It only affects professional analysts, not individual investors' from q_8;

with q_9 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 9, 'Why do recency bias and confirmation bias often reinforce each other?', 'b', 'A recent trend can form a belief, which confirmation bias then reinforces by filtering for supporting evidence.', 'These biases frequently compound rather than cancel out, and neither is limited to a single asset class.'
  from lessons where slug = 'behavioral-finance'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'They are unrelated biases that never interact' from q_9
union all select id, 'b', 'A recent trend can shape a belief, which then leads an investor to seek out only information confirming that belief' from q_9
union all select id, 'c', 'They cancel each other out completely' from q_9
union all select id, 'd', 'They only apply to bond investors, not equity investors' from q_9;

with q_10 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 10, 'What is a practical way investors can reduce the influence of behavioral biases?', 'b', 'Setting rules-based criteria in advance reduces reliance on in-the-moment judgment where biases exert the most influence.', 'Relying on gut instinct or deciding right after a big move amplifies bias-driven behavior, and avoiding review removes a tool for correcting bias.'
  from lessons where slug = 'behavioral-finance'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'Rely entirely on gut instinct during periods of market stress' from q_10
union all select id, 'b', 'Establish pre-committed, rules-based criteria for buying and selling before emotions are running high' from q_10
union all select id, 'c', 'Only make investment decisions immediately after a large market move' from q_10
union all select id, 'd', 'Avoid ever reviewing past investment decisions' from q_10;

-- ===== options-basics =====
insert into lesson_content (lesson_id, learning_outcomes, concepts, market_insight, key_takeaways, common_mistakes, portfolio_challenge, lesson_summary, xp_reward, coins_reward)
select id, ARRAY['Define a call option and a put option and explain the rights each one conveys.','Explain strike price, premium, and expiration and how they interact to determine an option''s payoff.','Distinguish between intrinsic value and time value in an option''s premium.','Describe basic use cases for options, including hedging with protective puts and generating income with covered calls.','Recognize the risks specific to options trading and why it requires a different risk framework than simply owning stock.']::text[], '[{"heading":"Calls and Puts - The Basic Mechanics","explanation":"An option is a contract giving its buyer a right, but not an obligation, to do something with an underlying asset by a specific date. A call gives the right to buy shares at a set price; a put gives the right to sell at a set price. For every buyer there is a seller who takes on the corresponding obligation, receiving the premium upfront. This is educational content, not a recommendation to trade options, which carry risks that differ from simply owning stock.","example":"An investor buys a call giving the right to buy 100 shares at $50, expiring in three months. If the stock rises to $65, they can exercise and immediately hold shares worth $65. If the stock stays below $50, the option expires worthless."},{"heading":"Strike Price, Premium, and Expiration","explanation":"The strike price is the fixed price at which shares can be bought or sold if exercised. The premium is what the buyer pays upfront, their maximum possible loss. The expiration date is the deadline for exercise. The same strike typically carries a higher premium the further away expiration is.","example":"A stock trades at $100. A call with a $105 strike expiring in one month might cost $2/share, while the same strike expiring in six months might cost $7/share, since more time provides more opportunity for a favorable move."},{"heading":"Intrinsic Value and Time Value","explanation":"An option''s premium splits into intrinsic value (the amount already in the money) and time value (the remainder, reflecting probability of becoming more valuable before expiration). Time value decays as expiration approaches, a process called time decay, which accelerates in the final weeks.","example":"A stock trades at $103. A call with a $100 strike has $3 of intrinsic value. If the premium is $5, $2 is time value. As expiration nears with no price change, that $2 gradually shrinks toward zero."},{"heading":"Basic Use Cases - Hedging and Income","explanation":"A protective put, buying a put on a stock you own, acts like insurance against a decline. A covered call, selling a call against shares you own, collects premium income but caps upside if the stock rises above the strike. Both trade off potential gain or certainty for a different risk profile. This is educational content, not personalized financial advice.","example":"An investor owns 100 shares at $80 and buys a protective put with a $75 strike for $2. If the stock falls to $60, the put limits the loss to $5/share plus the $2 premium, rather than the full $20/share loss."}]'::jsonb, 'With the S&P 500 near 5,800 and the VIX around 14, a relatively low reading, illustrative options on major index funds might show fairly modest premiums for near-term contracts, since low expected volatility translates into lower time value. This is a hypothetical, illustrative snapshot, not live market data.', ARRAY['A call option conveys the right to buy shares at a set price; a put option conveys the right to sell shares at a set price, each by a fixed expiration date.','The premium is the option buyer''s cost and maximum possible loss, since a worthless option can simply be allowed to expire.','An option''s premium consists of intrinsic value plus time value, which decays as expiration nears.','Protective puts function like insurance against a decline; covered calls generate income but cap upside potential.','Options carry distinct risks from owning stock outright, including the possibility of losing an entire premium.']::text[], ARRAY['Buying options without accounting for time decay, which can erode value even if the directional view is correct.','Treating a covered call''s premium income as free money without recognizing the capped upside trade-off.','Underestimating how much implied volatility affects option premiums, independent of price direction.','Using options to take on far more leverage and risk than intended.','Confusing options education with personalized financial advice.']::text[], 'Using your virtual portfolio, pick one holding and, as a paper exercise, work through what a protective put and a covered call would look like: choose a plausible strike and expiration for each, and describe the outcome if the stock rose 15% versus fell 15%.', 'Options are contracts built from strike price, premium, and expiration, whose value splits into intrinsic value and decaying time value. This lesson explains how these mechanics work; it is not personalized financial advice, and options carry risks that should be fully understood first.', 50, 20
from lessons where slug = 'options-basics';

with q_1 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 1, 'What right does a call option give its buyer?', 'b', 'A call gives the buyer the right, not obligation, to purchase shares at the strike price by expiration.', 'Selling at a set price describes a put; buying a call creates no obligation and no connection to dividends.'
  from lessons where slug = 'options-basics'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'The right to sell shares at a set price by a certain date' from q_1
union all select id, 'b', 'The right to buy shares at a set price by a certain date' from q_1
union all select id, 'c', 'An obligation to buy shares regardless of price' from q_1
union all select id, 'd', 'A guaranteed dividend payment from the underlying company' from q_1;

with q_2 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 2, 'What is the maximum possible loss for an option buyer?', 'b', 'An option buyer''s maximum loss is the premium paid, since they can let a worthless option expire.', 'Unlimited loss potential describes certain seller scenarios, not buyers, and there''s no doubling rule.'
  from lessons where slug = 'options-basics'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'Unlimited, with no cap' from q_2
union all select id, 'b', 'The premium paid for the option' from q_2
union all select id, 'c', 'The full value of the underlying shares' from q_2
union all select id, 'd', 'Double the premium paid' from q_2;

with q_3 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 3, 'What is the ''strike price'' of an option?', 'b', 'The strike price is the predetermined price at which shares may be bought or sold upon exercise.', 'The strike is fixed at contract creation, distinct from market price, premium, or commissions.'
  from lessons where slug = 'options-basics'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'The current market price of the underlying stock' from q_3
union all select id, 'b', 'The fixed price at which the underlying shares can be bought or sold if the option is exercised' from q_3
union all select id, 'c', 'The total premium paid for the contract' from q_3
union all select id, 'd', 'The commission charged by a broker' from q_3;

with q_4 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 4, 'Why does a longer-dated option typically carry a higher premium, all else equal?', 'b', 'More time gives more opportunity for a favorable move, increasing time value and premium.', 'All options are subject to time decay, pricing is market-driven, and strike is fixed at contract creation.'
  from lessons where slug = 'options-basics'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'Longer-dated options are exempt from time decay' from q_4
union all select id, 'b', 'More time provides more opportunity for the underlying price to move favorably before expiration' from q_4
union all select id, 'c', 'Longer-dated contracts are required by law to cost more' from q_4
union all select id, 'd', 'The strike price automatically increases with more time' from q_4;

with q_5 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 5, 'What is ''intrinsic value'' in the context of an option''s premium?', 'b', 'Intrinsic value is the portion of an option''s worth from being in the money right now.', 'The full premium includes both intrinsic and time value; there''s no government-set value, and time value is the separate remaining component.'
  from lessons where slug = 'options-basics'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'The entire premium paid for the option' from q_5
union all select id, 'b', 'The amount by which an option is already in the money based on the current stock price versus the strike price' from q_5
union all select id, 'c', 'A fixed government-set value for every option contract' from q_5
union all select id, 'd', 'The value of the time remaining until expiration' from q_5;

with q_6 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 6, 'What happens to an option''s time value as expiration approaches, assuming the stock price doesn''t change?', 'c', 'As less time remains for favorable movement, time value typically shrinks, known as time decay.', 'Time value generally decreases rather than staying flat or increasing, and has no mechanism converting to shares.'
  from lessons where slug = 'options-basics'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'Time value increases steadily' from q_6
union all select id, 'b', 'Time value stays exactly the same until the final day' from q_6
union all select id, 'c', 'Time value gradually decays toward zero' from q_6
union all select id, 'd', 'Time value converts automatically into additional shares' from q_6;

with q_7 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 7, 'What is a ''protective put'' designed to do?', 'b', 'A protective put rises in value if the stock falls, offsetting losses in exchange for the premium paid.', 'No option strategy guarantees against decline, and a protective put still requires paying a premium.'
  from lessons where slug = 'options-basics'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'Guarantee a stock will never decline in price' from q_7
union all select id, 'b', 'Act like insurance, offsetting some or all losses if a stock held in the portfolio falls sharply' from q_7
union all select id, 'c', 'Eliminate all premium costs for the investor' from q_7
union all select id, 'd', 'Automatically double an investor''s position size' from q_7;

with q_8 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 8, 'What is the key trade-off of writing a covered call against shares you already own?', 'b', 'Covered calls generate income but obligate selling at the strike if the stock rises above it.', 'A covered call doesn''t add downside risk beyond owning the stock, and doesn''t guarantee share retention or eliminate risk.'
  from lessons where slug = 'options-basics'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'You take on unlimited downside risk beyond simply owning the stock' from q_8
union all select id, 'b', 'You collect premium income now, but you cap your potential upside if the stock rises above the strike price' from q_8
union all select id, 'c', 'You are guaranteed to keep the shares regardless of price movement' from q_8
union all select id, 'd', 'You eliminate all risk associated with holding the stock' from q_8;

with q_9 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 9, 'Why does a more volatile stock generally have higher option premiums, all else equal?', 'b', 'Higher expected volatility raises the probability of a favorable outcome, increasing time value.', 'Regulation doesn''t set prices, options can be written on volatile stocks, and volatility affects time value, not whether intrinsic value exists.'
  from lessons where slug = 'options-basics'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'Volatile stocks are required to trade at higher prices by regulation' from q_9
union all select id, 'b', 'Greater expected price swings raise the odds of a favorable move for the option holder, increasing time value' from q_9
union all select id, 'c', 'Volatile stocks never have any intrinsic value' from q_9
union all select id, 'd', 'Options cannot be written on volatile stocks' from q_9;

with q_10 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 10, 'What is the most important reminder when learning about options as covered in this lesson?', 'b', 'Understanding option mechanics is educational, not a recommendation, and carries real risk of losing the full premium.', 'No strategy guarantees outperformance or eliminates loss risk, and options differ meaningfully from owning shares.'
  from lessons where slug = 'options-basics'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'Options guarantee better returns than owning stock outright' from q_10
union all select id, 'b', 'This content explains how options mechanics work; it is not personalized financial advice, and options carry real risks including loss of the full premium' from q_10
union all select id, 'c', 'Anyone can trade options without any risk of loss' from q_10
union all select id, 'd', 'Options are identical to owning shares in every respect' from q_10;

-- ===== taxes =====
insert into lesson_content (lesson_id, learning_outcomes, concepts, market_insight, key_takeaways, common_mistakes, portfolio_challenge, lesson_summary, xp_reward, coins_reward)
select id, ARRAY['Distinguish short-term from long-term capital gains and explain why the holding period matters.','Explain the conceptual difference between tax-deferred and tax-advantaged retirement accounts like a traditional 401(k)/IRA versus a Roth account.','Describe how tax-loss harvesting works at a high level and what rule investors must be aware of when using it.','Explain how dividends can be taxed differently depending on whether they are qualified or ordinary.','Recognize that tax rules vary by country and that this lesson is educational, not personalized tax advice.']::text[], '[{"heading":"Capital Gains - Short-Term vs. Long-Term","explanation":"A capital gain is profit from selling an investment above its cost basis. In the U.S., a short-term gain (held one year or less) is taxed at ordinary income rates; a long-term gain (held more than one year) is taxed at preferential, lower rates. This encourages longer holding periods. Tax rules vary by country; this is educational, not personalized tax advice.","example":"An investor sells shares held 10 months for a $4,000 gain, taxed at a 32% ordinary rate, a $1,280 bill. If held two more months to cross one year, the same gain is taxed at a 15% long-term rate, a $600 bill, an $680 difference purely from timing."},{"heading":"Tax-Advantaged Retirement Accounts","explanation":"A traditional account allows contributions to reduce taxable income now, with tax-deferred growth, but withdrawals are taxed as ordinary income later. A Roth account uses after-tax contributions with tax-free growth and tax-free qualified withdrawals. The choice often depends on comparing current versus expected future tax rates.","example":"Two investors each contribute $6,000/year for 30 years. One uses a traditional account, deducting contributions but paying tax on withdrawals. The other uses Roth, no deduction but tax-free withdrawals. If tax rates are similar at contribution and withdrawal, outcomes are similar; the difference emerges when rates differ."},{"heading":"Tax-Loss Harvesting","explanation":"Tax-loss harvesting is selling an investment at a loss to offset capital gains elsewhere, and potentially a limited amount of ordinary income. The U.S. wash sale rule disallows the loss if the same or substantially identical security is repurchased within 30 days before or after the sale.","example":"An investor with a $5,000 unrealized loss and $5,000 of gains elsewhere sells the losing position, offsetting the gain and eliminating that year''s capital gains tax. To maintain exposure, they might buy a similar but not identical fund to avoid the wash sale rule."},{"heading":"Dividend Taxation - Qualified vs. Ordinary","explanation":"Qualified dividends, generally from U.S. corporations held for a minimum period, are taxed at preferential long-term capital gains rates. Ordinary/non-qualified dividends, including some REIT distributions, are taxed at regular income rates. This distinction means identical dividend income can face very different tax bills.","example":"An investor receives $1,000 in qualified dividends taxed at 15%, a $150 bill. A second investor receives the same $1,000 from a REIT, taxed as ordinary income at 32%, a $320 bill on identical dividend income."}]'::jsonb, 'With the S&P 500 near 5,800 after a period of broad gains, illustrative year-end portfolio reviews often highlight both winners and laggards even within a rising market. This is exactly the kind of environment where tax-loss harvesting is commonly considered, mindful of the wash sale rule. This is illustrative for educational purposes, not a specific recommendation.', ARRAY['Long-term capital gains, assets held over one year in the U.S., are generally taxed at lower rates than short-term gains.','Traditional accounts defer taxes until withdrawal; Roth accounts are funded with after-tax money but grow and withdraw tax-free.','Tax-loss harvesting can offset gains and reduce a current year''s tax bill, but the wash sale rule disallows the benefit if repurchased too quickly.','Qualified dividends are generally taxed at lower capital gains rates, while ordinary dividends are taxed as regular income.','Tax rules vary significantly by country and change over time - this lesson is educational, not personalized tax advice.']::text[], ARRAY['Selling a winning position just before crossing the one-year mark, unnecessarily triggering short-term rates.','Repurchasing a substantially identical security too quickly after a tax-loss sale, violating the wash sale rule.','Assuming all dividends are taxed the same way, without checking if they are qualified or ordinary.','Choosing between traditional and Roth accounts without considering expected future tax rates.','Treating general tax information as a substitute for advice tailored to one''s own country and situation.']::text[], 'Review your virtual portfolio and identify one holding you''ve held for close to, but under, one year. Note the hypothetical difference in tax treatment if you sold today versus waiting to cross the one-year mark, as a conceptual exercise.', 'Taxes are not just an afterthought - holding periods, account type, timing of gains and losses, and dividend classification can all meaningfully change what an investor keeps. Actual rules vary by country, so nothing here is personalized tax advice.', 50, 20
from lessons where slug = 'taxes';

with q_1 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 1, 'In the U.S. tax system, what generally distinguishes a short-term capital gain from a long-term capital gain?', 'b', 'The one-year holding threshold determines short-term versus long-term classification and tax rate.', 'Neither the gain amount, asset type, nor investor age determines the classification, only holding period.'
  from lessons where slug = 'taxes'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'The dollar amount of the gain' from q_1
union all select id, 'b', 'Whether the asset was held for one year or less versus more than one year' from q_1
union all select id, 'c', 'Whether the investment was a stock or a bond' from q_1
union all select id, 'd', 'The investor''s age at the time of sale' from q_1;

with q_2 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 2, 'Why might an investor wait to sell until after the one-year holding mark?', 'b', 'Long-term gains qualify for lower preferential rates compared to short-term gains taxed as ordinary income.', 'Holding period has no effect on sale price or risk, and there''s no minimum holding requirement.'
  from lessons where slug = 'taxes'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'It guarantees a higher sale price' from q_2
union all select id, 'b', 'Long-term capital gains are generally taxed at lower rates than short-term gains' from q_2
union all select id, 'c', 'It removes all risk of the investment declining in value' from q_2
union all select id, 'd', 'It is legally required in the U.S.' from q_2;

with q_3 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 3, 'What is the key difference between a traditional and a Roth retirement account?', 'b', 'Traditional reduces taxable income now and taxes withdrawals later; Roth uses after-tax money for tax-free withdrawals.', 'Eligibility isn''t strictly divided by income level, and neither account inherently produces higher returns.'
  from lessons where slug = 'taxes'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'Traditional accounts are only for high-income earners, Roth accounts are only for low-income earners' from q_3
union all select id, 'b', 'Traditional accounts offer an upfront tax deduction but tax withdrawals later; Roth accounts have no upfront deduction but offer tax-free withdrawals' from q_3
union all select id, 'c', 'Roth accounts guarantee higher investment returns than traditional accounts' from q_3
union all select id, 'd', 'There is no meaningful difference between the two account types' from q_3;

with q_4 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 4, 'What determines whether a traditional or Roth account produces a better after-tax outcome?', 'b', 'The relative benefit depends on whether current or future expected tax rates are higher.', 'Marital status and brokerage choice affect other aspects, but the core trade-off is about current versus future tax rates.'
  from lessons where slug = 'taxes'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'The color of the account statement' from q_4
union all select id, 'b', 'A comparison between the investor''s current tax rate and their expected tax rate in retirement' from q_4
union all select id, 'c', 'Whether the investor is married' from q_4
union all select id, 'd', 'The specific brokerage firm used' from q_4;

with q_5 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 5, 'What is ''tax-loss harvesting''?', 'b', 'Tax-loss harvesting realizes a loss specifically to offset gains and reduce the current tax bill.', 'Dividend reinvestment, trading penalties, and subsidies are unrelated concepts.'
  from lessons where slug = 'taxes'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'Automatically reinvesting all dividends into new shares' from q_5
union all select id, 'b', 'Intentionally selling an investment at a loss to offset capital gains for tax purposes' from q_5
union all select id, 'c', 'A penalty imposed for selling investments too quickly' from q_5
union all select id, 'd', 'A government subsidy paid to all investors annually' from q_5;

with q_6 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 6, 'What does the U.S. ''wash sale rule'' prevent?', 'b', 'The wash sale rule disallows the loss if a substantially identical security is repurchased within the 30-day window.', 'The rule doesn''t ban selling at a loss outright and has no connection to holding periods or foreign dividends.'
  from lessons where slug = 'taxes'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'Selling any investment at a loss under any circumstances' from q_6
union all select id, 'b', 'Claiming a tax loss if the investor buys the same or a substantially identical security within 30 days before or after the sale' from q_6
union all select id, 'c', 'Holding an investment for more than one year' from q_6
union all select id, 'd', 'Receiving dividends from foreign companies' from q_6;

with q_7 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 7, 'What generally happens if realized capital losses exceed realized capital gains in a given year in the U.S.?', 'b', 'Excess losses can offset a limited amount of ordinary income, with the remainder carried forward.', 'Excess losses aren''t forfeited, there''s no penalty tax, and future dividends aren''t affected.'
  from lessons where slug = 'taxes'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'The excess loss disappears permanently and cannot be used' from q_7
union all select id, 'b', 'A limited amount can typically offset ordinary income, with any remainder carried forward to future years' from q_7
union all select id, 'c', 'The investor is required to pay an additional penalty tax' from q_7
union all select id, 'd', 'All future dividends become tax-free' from q_7;

with q_8 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 8, 'What is a ''qualified dividend'' generally taxed at, compared to an ''ordinary'' non-qualified dividend?', 'b', 'Qualified dividends get preferential lower rates; ordinary dividends are taxed as regular income.', 'The two categories aren''t taxed identically, and neither is automatically entirely tax-free.'
  from lessons where slug = 'taxes'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'The same rate in all cases' from q_8
union all select id, 'b', 'Qualified dividends are generally taxed at preferential long-term capital gains rates, while ordinary dividends are taxed at regular income rates' from q_8
union all select id, 'c', 'Qualified dividends are always tax-free' from q_8
union all select id, 'd', 'Ordinary dividends are always tax-free' from q_8;

with q_9 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 9, 'Why might REIT dividends commonly be taxed differently than dividends from a typical U.S. corporation?', 'b', 'REIT dividends are commonly treated as ordinary income due to how REITs are taxed at the corporate level.', 'There''s nothing illegal about reporting REIT income, REITs aren''t exempt from shareholder-level tax, and they aren''t restricted to Roth accounts.'
  from lessons where slug = 'taxes'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'REIT dividends are always illegal to report' from q_9
union all select id, 'b', 'REIT dividends are often classified as ordinary, non-qualified, rather than qualified dividends' from q_9
union all select id, 'c', 'REITs are exempt from all taxation on shareholders' from q_9
union all select id, 'd', 'REIT dividends can only be received in a Roth account' from q_9;

with q_10 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 10, 'Why is it important to remember that general tax education may not apply the same way to every investor?', 'b', 'Tax laws differ by country, change through legislation, and apply differently depending on individual situations.', 'Tax rules aren''t uniform globally or static, all investors are subject to relevant rules, and general education isn''t legally binding advice.'
  from lessons where slug = 'taxes'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'Because tax rules are identical worldwide and never change' from q_10
union all select id, 'b', 'Because tax rates, account rules, and classifications vary by country, can change over time, and depend on individual circumstances' from q_10
union all select id, 'c', 'Because only professional investors pay any taxes at all' from q_10
union all select id, 'd', 'Because general tax education is legally binding advice' from q_10;

-- ===== dollar-cost-averaging =====
insert into lesson_content (lesson_id, learning_outcomes, concepts, market_insight, key_takeaways, common_mistakes, portfolio_challenge, lesson_summary, xp_reward, coins_reward)
select id, ARRAY['Define dollar-cost averaging and explain why it typically produces an average cost per share lower than the simple average price paid.','Compare dollar-cost averaging with lump-sum investing, including the historical odds of each outperforming.','Calculate a blended cost basis across multiple purchases made at different prices.','Identify the behavioral and practical advantages of dollar-cost averaging beyond its mathematics.','Recognize the limitations of dollar-cost averaging and the situations where it is not the optimal choice.']::text[], '[{"heading":"How Dollar-Cost Averaging Works","explanation":"Dollar-cost averaging (DCA) means committing a fixed dollar amount to an investment at regular, predetermined intervals, such as monthly or biweekly, regardless of whether the price is high or low at each purchase date. Because the dollar amount is fixed rather than the number of shares, a lower price automatically buys more shares and a higher price buys fewer. Over several purchases, this produces a quantity-weighted average cost per share that is mathematically pulled below the simple arithmetic average of the prices paid, as long as the price fluctuates rather than moves in a single straight line.","example":"An investor commits $1,000 at the start of each quarter to an index fund priced at $50, $40, $25, and $50 over four quarters. That buys 20, 25, 40, and 20 shares respectively, for 105 shares total on $4,000 invested. The average cost per share works out to about $38.10, noticeably below the simple average price of $41.25 across the four quarters."},{"heading":"Dollar-Cost Averaging vs Lump-Sum Investing","explanation":"When an investor already holds a lump sum of cash, the choice is not whether to invest but when. Investing the entire amount immediately (lump sum) versus spreading it out on a DCA schedule are the two main options. Because equity markets have historically risen over most multi-year periods, holding part of the money in cash while it waits its turn tends to cost more in forgone market gains than it saves in avoided drops. Historical studies generally find lump-sum investing outperforms a phased-in DCA approach in a majority of periods, often cited around two-thirds of the time.","example":"An investor with $12,000 to deploy could invest it all on day one, or spread it as $1,000 per month over a year. In most historical 12-month windows for U.S. large-cap stocks, the lump-sum version has ended the year ahead of the phased-in version."},{"heading":"Behavioral and Practical Advantages","explanation":"Even though DCA does not maximize expected return for an existing lump sum, it offers real practical value. It removes the need to predict short-term price movements. It also fits naturally with how most people actually receive money, as recurring paychecks rather than lump sums. Perhaps most importantly, DCA reduces the emotional weight of a single decision, converting a single high-stakes decision into a series of smaller, lower-stakes ones.","example":"A biweekly payroll contribution into a 401(k) is a naturally occurring form of DCA. Each paycheck automatically purchases fund shares at whatever price prevails on that date, smoothing entry prices across dozens of paychecks per year."},{"heading":"Limitations and When DCA Is Not Enough","explanation":"DCA only smooths the price at which capital enters the market; it provides no protection once the schedule is complete and the full amount is invested. It is also not a substitute for an appropriate asset allocation or diversification strategy, and stretching a DCA schedule out excessively long can mean holding large cash balances that lag inflation while waiting to be deployed.","example":"An investor who finishes a 12-month DCA schedule into equities right before a prolonged bear market experiences the decline just as fully as a lump-sum investor would have, because the smoothing benefit only applied to the entry period that has already ended."}]'::jsonb, 'With the S&P 500 trading around the 5,800 level in this illustrative scenario, valuations across large-cap U.S. equities remain historically elevated by several standard metrics. In an environment like this, some investors hesitate to commit new savings all at once, worried about entering near a local peak. This is precisely the situation where dollar-cost averaging is most often discussed: not because it mathematically outperforms a lump sum, but because it offers a structured way to keep contributing through uncertainty rather than sitting entirely in cash. This is an illustrative scenario for educational purposes, not a live market feed.', ARRAY['DCA invests a fixed dollar amount at regular intervals, buying more shares when prices are low and fewer when prices are high.','This produces an average cost per share that is typically below the simple average price paid over the period.','For a lump sum already in hand, historical evidence generally favors investing it immediately over phasing it in.','DCA''s main value lies in reducing regret and emotional risk, and in fitting naturally with recurring income like paychecks.','DCA smooths the entry price only; it provides no protection against a decline that begins after the schedule ends.']::text[], ARRAY['Treating DCA as a strategy that reliably beats lump-sum investing, rather than a behavioral risk-management tool.','Extending a DCA schedule indefinitely out of fear, leaving large amounts of cash uninvested and losing ground to inflation.','Abandoning a DCA schedule the moment prices fall, which defeats the purpose of buying more shares at lower prices.','Ignoring the tax lot record-keeping that accumulates from multiple purchase dates and cost bases.','Assuming DCA offers ongoing protection after the schedule is complete.']::text[], 'Using your virtual portfolio, set up a simulated 6-month dollar-cost averaging schedule into a broad market index fund, investing an equal virtual amount each month. At the end of the simulation, calculate your average cost per share and compare it to the simple average of the six monthly prices.', 'Dollar-cost averaging trades some expected return for a smoother, more behaviorally manageable path into the market, and it works especially well with recurring income like paychecks. It is not a guaranteed way to beat a lump sum, but for many investors it is the difference between consistently investing and not investing at all.', 50, 20
from lessons where slug = 'dollar-cost-averaging';

with q_1 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 1, 'What best defines dollar-cost averaging?', 'a', 'DCA is defined by investing a fixed amount on a regular schedule, independent of price at each interval.', 'Lump-sum investing deploys all capital immediately, buying-the-dip requires price triggers, and technical-indicator buying is market timing, none of which describe DCA''s fixed schedule.'
  from lessons where slug = 'dollar-cost-averaging'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'Investing a fixed dollar amount at regular intervals regardless of price' from q_1
union all select id, 'b', 'Investing your entire investable cash as soon as you have it' from q_1
union all select id, 'c', 'Buying only when prices have fallen by a set percentage' from q_1
union all select id, 'd', 'Adjusting purchase amounts based on technical indicators' from q_1;

with q_2 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 2, 'Why does DCA typically lower average cost per share relative to the simple average share price?', 'a', 'Since the dollar amount is fixed, a lower price buys more shares and a higher price buys fewer, pulling the average cost below the simple average.', 'DCA does not guarantee buying at the lowest price and is unrelated to broker discounts or dividend reinvestment.'
  from lessons where slug = 'dollar-cost-averaging'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'Because it purchases more shares when prices are low and fewer shares when prices are high' from q_2
union all select id, 'b', 'Because brokers give volume discounts for recurring purchases' from q_2
union all select id, 'c', 'Because it always buys at the lowest price of the period' from q_2
union all select id, 'd', 'Because dividends are reinvested at a discount' from q_2;

with q_3 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 3, 'An investor invests $1,000 per quarter at prices of $50, $40, $25, and $50. What is the approximate average cost per share versus the simple average of $41.25?', 'a', 'Total invested ($4,000) divided by total shares (105) is about $38.10, lower than $41.25 because more shares were bought at $25.', 'The DCA cost basis is shares-weighted, not a simple average, and is pulled down by extra shares bought at the lowest price.'
  from lessons where slug = 'dollar-cost-averaging'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'About $38.10, lower than the simple average price' from q_3
union all select id, 'b', 'About $41.25, equal to the simple average' from q_3
union all select id, 'c', 'About $45.00, higher than the simple average' from q_3
union all select id, 'd', 'About $50.00, matching the highest price' from q_3;

with q_4 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 4, 'What does historical evidence generally suggest about lump-sum investing versus DCA for a lump sum already in hand?', 'a', 'Because markets rise over most multi-year periods, delaying full investment has historically cost more than it saved, in most periods studied.', 'No strategy guarantees outperformance; DCA''s edge is managing risk and emotion, not average return.'
  from lessons where slug = 'dollar-cost-averaging'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'Lump-sum investing has historically outperformed DCA roughly two-thirds of the time' from q_4
union all select id, 'b', 'DCA has outperformed lump-sum investing in the vast majority of periods' from q_4
union all select id, 'c', 'Lump-sum and DCA produce identical returns by definition' from q_4
union all select id, 'd', 'DCA guarantees higher returns over any 10-year period' from q_4;

with q_5 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 5, 'What is the primary behavioral benefit of using DCA when a large lump sum arrives at once?', 'a', 'Spreading purchases over time reduces the psychological impact of unlucky timing.', 'DCA reduces bad-timing impact but does not eliminate market risk, raise expected returns, or remove the need for allocation decisions.'
  from lessons where slug = 'dollar-cost-averaging'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'It reduces the regret and emotional risk of investing everything right before a downturn' from q_5
union all select id, 'b', 'It eliminates market risk entirely' from q_5
union all select id, 'c', 'It increases expected returns above lump-sum investing' from q_5
union all select id, 'd', 'It removes the need for any asset allocation decision' from q_5;

with q_6 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 6, 'Which of the following describes a genuine limitation of dollar-cost averaging?', 'a', 'Once fully invested, DCA offers no ongoing protection against a sustained decline.', 'DCA avoids price prediction, is commonly automated via payroll, and applies to both funds and individual securities.'
  from lessons where slug = 'dollar-cost-averaging'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'It only smooths the entry price and does not protect against a prolonged decline after the schedule is complete' from q_6
union all select id, 'b', 'It requires predicting future prices accurately' from q_6
union all select id, 'c', 'It cannot be automated' from q_6
union all select id, 'd', 'It only works with individual stocks, not funds' from q_6;

with q_7 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 7, 'Why is a 401(k) contribution schedule a natural example of dollar-cost averaging?', 'a', 'Regular payroll deductions invested each period are a naturally occurring form of DCA.', 'There is no manual timing, contributions are typically per pay period not annual, and DCA applies fully to retirement investing.'
  from lessons where slug = 'dollar-cost-averaging'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'Because contributions are deducted each pay period and invested automatically at whatever price prevails' from q_7
union all select id, 'b', 'Because 401(k) providers manually time entries to avoid volatility' from q_7
union all select id, 'c', 'Because 401(k) contributions are only invested once a year' from q_7
union all select id, 'd', 'Because DCA does not apply to retirement accounts' from q_7;

with q_8 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 8, 'What does each periodic purchase under a DCA schedule create for tax purposes?', 'a', 'Every periodic purchase establishes a separate tax lot relevant for future capital gains calculations.', 'DCA purchases are not dividend reinvestments, do not create new accounts, and are ordinary taxable purchases.'
  from lessons where slug = 'dollar-cost-averaging'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'A distinct tax lot with its own purchase date and cost basis' from q_8
union all select id, 'b', 'A new dividend reinvestment plan' from q_8
union all select id, 'c', 'A new brokerage account' from q_8
union all select id, 'd', 'A tax-free transaction' from q_8;

with q_9 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 9, 'What does the concept of dollar-cost averaging out refer to?', 'a', 'A similar fixed schedule applied to withdrawals smooths the exit, reducing the risk of withdrawing during a downturn.', 'It is not a tax rule, does not mandate selling on price increases, and is not about pausing contributions.'
  from lessons where slug = 'dollar-cost-averaging'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'Applying the same fixed-schedule approach in reverse, withdrawing a fixed amount at regular intervals during retirement' from q_9
union all select id, 'b', 'A method for lowering DCA''s tax rate' from q_9
union all select id, 'c', 'A rule requiring you to sell whenever prices rise' from q_9
union all select id, 'd', 'A term for suspending DCA during recessions' from q_9;

with q_10 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 10, 'Which investor is best suited to using DCA for a large lump sum received today?', 'a', 'DCA is most valuable as a behavioral tool for investors who would otherwise delay indefinitely.', 'A confident, risk-tolerant, or purely return-maximizing investor is generally better served by lump-sum investing historically.'
  from lessons where slug = 'dollar-cost-averaging'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'An investor who would otherwise stay in cash for months out of fear of a bad entry point' from q_10
union all select id, 'b', 'An investor certain markets will only rise, with no aversion to risk' from q_10
union all select id, 'c', 'An investor seeking to maximize expected long-run return above all else' from q_10
union all select id, 'd', 'An investor who wants to avoid ever forming an asset allocation' from q_10;

-- ===== value-investing =====
insert into lesson_content (lesson_id, learning_outcomes, concepts, market_insight, key_takeaways, common_mistakes, portfolio_challenge, lesson_summary, xp_reward, coins_reward)
select id, ARRAY['Define value investing and explain the concept of intrinsic value.','Explain the margin of safety principle and why it protects against analytical error.','Identify and interpret core valuation metrics used to screen for value opportunities, including P/E, P/B, P/FCF, and EV/EBITDA.','Distinguish a genuine value opportunity from a value trap.','Describe how value investing philosophy evolved from an asset-based approach toward a quality-focused approach.']::text[], '[{"heading":"Intrinsic Value and Price vs Value","explanation":"Value investing rests on the idea that a business has an intrinsic value, distinct from whatever price the market happens to be quoting on a given day. This is often illustrated through the allegory of Mr. Market, an imaginary business partner who shows up daily offering to buy your shares or sell you more at a price set by his current mood. A disciplined investor is free to ignore his quote most days and only transact when his price is clearly attractive relative to an independently formed estimate of value.","example":"A hypothetical company generates steady free cash flow and, based on a DCF estimate, appears to be worth roughly $65 per share. If the market offers shares at $40, a value investor sees a meaningful gap and may view this as an attractive opportunity."},{"heading":"Margin of Safety","explanation":"Because any estimate of intrinsic value is built on assumptions that could be wrong, value investors insist on buying at a meaningful discount to their estimated value. This discount, the margin of safety, acts as a buffer that can absorb analytical mistakes or unforeseen bad news. The size of the margin typically scales with the uncertainty of the estimate.","example":"If a company is estimated to be worth $65 per share, a value investor applying a 30% margin of safety would look to buy only at or below roughly $45.50, leaving room for the estimate to be too optimistic."},{"heading":"Valuation Metrics and Screening","explanation":"Value investors commonly use ratios to screen for potentially undervalued companies. P/E compares price to earnings; P/B compares price to accounting net asset value, especially useful for asset-heavy businesses; P/FCF focuses on actual cash generated; EV/EBITDA accounts for debt levels. No single metric tells the whole story, so value investors typically triangulate across several.","example":"Company A trades at a P/E of 10 with EV/EBITDA of 6, while Company B trades at a P/E of 22 with EV/EBITDA of 13. Company A screens as statistically cheaper, prompting further investigation into whether that discount is a genuine opportunity."},{"heading":"Value Traps and Qualitative Judgment","explanation":"A value trap is a stock that looks inexpensive on standard metrics but stays cheap because the underlying business is genuinely deteriorating. Avoiding value traps requires qualitative judgment: assessing whether competitive advantages are durable, whether management allocates capital sensibly, and whether earnings will stabilize.","example":"A traditional retailer facing structural online competition may trade at a low P/E of 8. If its earnings keep shrinking as market share erodes, the low multiple reflects ongoing deterioration rather than mispricing, making it a value trap."}]'::jsonb, 'In this illustrative scenario, with the S&P 500 near the 5,800 level, valuation dispersion between growth-heavy and value-oriented sectors remains historically wide, with sectors like financials and energy often trading at single-digit-to-low-double-digit P/E multiples compared with considerably higher multiples for mega-cap technology names. This description is illustrative and educational, not a live data feed or a recommendation.', ARRAY['Intrinsic value is an independent estimate of what a business is worth, separate from its current quoted market price.','Margin of safety means buying meaningfully below estimated intrinsic value to cushion against error.','P/E, P/B, P/FCF, and EV/EBITDA are complementary screening tools, not standalone verdicts.','A value trap is a stock that is cheap because its business is genuinely deteriorating, not mispriced.','Value investing has evolved from asset-based bargain hunting toward paying fair prices for durable, high-quality businesses.']::text[], ARRAY['Buying a stock solely because it has a low P/E or P/B without investigating why it is cheap.','Confusing a falling stock price with an improving margin of safety without reassessing intrinsic value.','Ignoring deteriorating fundamentals in favor of a single attractive-looking ratio.','Abandoning a value position during underperformance without revisiting the original thesis.','Applying the same margin of safety to every business regardless of predictability.']::text[], 'Using your virtual portfolio, identify one company trading at a discount to its historical average P/E or P/B ratio. Research whether the discount reflects a temporary setback or structural decline, then record your reasoning for whether it''s a genuine opportunity or a value trap.', 'Value investing combines a disciplined estimate of what a business is truly worth with the patience to buy only at a meaningful discount to that estimate. Its biggest risk is mistaking a deteriorating business for an overlooked bargain.', 50, 20
from lessons where slug = 'value-investing';

with q_1 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 1, 'Which of the following best defines intrinsic value?', 'a', 'Intrinsic value is an analytical estimate of underlying worth, distinct from the quoted market price.', 'Market price, 52-week average, and book value are observable figures, not the analytical estimate intrinsic value refers to.'
  from lessons where slug = 'value-investing'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'An estimate of what a business is fundamentally worth based on its assets and future cash flows, independent of market price' from q_1
union all select id, 'b', 'The price a stock last traded at' from q_1
union all select id, 'c', 'The average price of a stock over the past 52 weeks' from q_1
union all select id, 'd', 'The book value on the balance sheet only' from q_1;

with q_2 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 2, 'What is the purpose of the margin of safety principle?', 'a', 'Buying below the estimate provides a buffer that can absorb analytical mistakes or negative surprises.', 'Margin of safety is a valuation discipline, not a return guarantee, diversification rule, or tax mechanism.'
  from lessons where slug = 'value-investing'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'To buy at a discount to estimated intrinsic value, cushioning against analytical errors' from q_2
union all select id, 'b', 'To guarantee a minimum annual return' from q_2
union all select id, 'c', 'To ensure diversification across at least 20 stocks' from q_2
union all select id, 'd', 'To avoid paying taxes on gains' from q_2;

with q_3 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 3, 'What does the Mr. Market allegory illustrate?', 'a', 'The allegory frames daily prices as coming from an emotional partner, useful only when attractive relative to your own estimate.', 'The allegory concerns investor psychology, not a pricing algorithm, an institution, or a trading mandate.'
  from lessons where slug = 'value-investing'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'That market prices reflect a moody counterparty whose quotes an investor can accept or ignore based on independent judgment' from q_3
union all select id, 'b', 'A computer algorithm that sets fair value for all stocks' from q_3
union all select id, 'c', 'The single largest institutional investor in a market' from q_3
union all select id, 'd', 'A rule requiring investors to trade every day' from q_3;

with q_4 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 4, 'What is an important nuance in interpreting a low P/E ratio?', 'a', 'A cheap multiple can be a genuine mispricing or an accurate reflection of decline, requiring further analysis.', 'P/E is a core value tool, but a low P/E doesn''t guarantee undervaluation, and it can still be positive.'
  from lessons where slug = 'value-investing'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'A low P/E can reflect either undervaluation or justified pessimism about a deteriorating business' from q_4
union all select id, 'b', 'A low P/E always means the stock is a bargain' from q_4
union all select id, 'c', 'P/E ratios are irrelevant to value investing' from q_4
union all select id, 'd', 'A low P/E always means the company has no earnings' from q_4;

with q_5 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 5, 'For which type of business is the P/B ratio especially useful?', 'a', 'P/B is most informative where value is closely tied to tangible balance sheet assets.', 'Asset-light businesses derive value from intangibles P/B doesn''t capture well; it''s unrelated to negative-earnings or currency screens.'
  from lessons where slug = 'value-investing'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'Asset-heavy businesses like banks or industrials' from q_5
union all select id, 'b', 'Software companies with minimal physical assets' from q_5
union all select id, 'c', 'Companies with negative earnings only' from q_5
union all select id, 'd', 'Currency trading strategies' from q_5;

with q_6 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 6, 'What defines a value trap?', 'a', 'A value trap''s low valuation reflects real, ongoing deterioration rather than mispricing.', 'A recovering stock is a successful value investment, not a trap; the term has nothing to do with regulation or tax strategy.'
  from lessons where slug = 'value-investing'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'A stock that appears statistically cheap but stays cheap because the underlying business is genuinely deteriorating' from q_6
union all select id, 'b', 'A stock that is cheap and later recovers to fair value' from q_6
union all select id, 'c', 'A legal trap set by regulators for short sellers' from q_6
union all select id, 'd', 'A tax strategy used exclusively by value investors' from q_6;

with q_7 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 7, 'What characterizes Benjamin Graham''s net-net approach to value investing?', 'a', 'Graham''s approach looked for bargains priced below net current asset value, offering a substantial margin of safety.', 'It is an asset-based screen, not free-cash-flow or dividend based, and says nothing about holding forever.'
  from lessons where slug = 'value-investing'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'Buying stocks trading below net current asset value, a deep-value asset-based screen' from q_7
union all select id, 'b', 'Buying only companies with a free cash flow yield above 10%' from q_7
union all select id, 'c', 'A strategy focused exclusively on dividend growth' from q_7
union all select id, 'd', 'A rule to never sell a stock once purchased' from q_7;

with q_8 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 8, 'How did value investing evolve toward emphasizing business quality?', 'a', 'Later value investing emphasized paying a fair price for a wonderful business over a bargain price for an average one.', 'This evolution still relies on valuation discipline; it is not momentum-based, debt-free-only, or small-cap-only.'
  from lessons where slug = 'value-investing'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'Moving from buying statistically cheap, mediocre businesses toward paying fair prices for high-quality, durable-moat businesses' from q_8
union all select id, 'b', 'Abandoning valuation discipline entirely in favor of momentum' from q_8
union all select id, 'c', 'Focusing exclusively on companies with no debt' from q_8
union all select id, 'd', 'Only investing in companies smaller than $100 million in market cap' from q_8;

with q_9 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 9, 'Why is value investing often described as contrarian?', 'a', 'Bargains are more likely found where sentiment has turned negative, making value investing frequently contrarian.', 'Popularity, consensus ratings, and avoiding recent declines are not what defines the contrarian character of value investing.'
  from lessons where slug = 'value-investing'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'It often requires buying assets that are currently out of favor or overlooked by most other investors' from q_9
union all select id, 'b', 'It requires following the most popular stocks in the market' from q_9
union all select id, 'c', 'It means buying only what analysts rate as a strong buy' from q_9
union all select id, 'd', 'It avoids any stock that has recently declined in price' from q_9;

with q_10 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 10, 'What is a key risk that value investors must be prepared to accept?', 'a', 'Value strategies have historically gone through extended underperformance, testing patience even when the logic is sound.', 'No strategy is risk-free or reliably lower-volatility in every environment, and value hasn''t beaten growth over every window.'
  from lessons where slug = 'value-investing'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'Value investing can underperform the broader market for extended multi-year periods before its thesis plays out, if it does at all' from q_10
union all select id, 'b', 'Value investing produces smoother, lower-volatility returns than any other strategy in all environments' from q_10
union all select id, 'c', 'Value investing is risk-free because it buys assets below their worth' from q_10
union all select id, 'd', 'Value stocks always outperform growth stocks over any five-year period' from q_10;

-- ===== growth-investing =====
insert into lesson_content (lesson_id, learning_outcomes, concepts, market_insight, key_takeaways, common_mistakes, portfolio_challenge, lesson_summary, xp_reward, coins_reward)
select id, ARRAY['Define growth investing and identify the typical characteristics of growth companies.','Explain why growth investors are willing to pay higher valuation multiples and how the PEG ratio contextualizes that premium.','Explain why growth stocks tend to be more sensitive to changes in interest rates than the broader market.','Compare the risk and reward profile of growth investing with that of value investing.','Recognize warning signs that distinguish narrative-driven growth stories from fundamentally sound growth companies.']::text[], '[{"heading":"Characteristics of Growth Companies","explanation":"Growth investing focuses on companies expected to increase revenue and earnings meaningfully faster than the broader market. These companies typically reinvest most or all of their earnings back into the business rather than paying dividends, on the theory that reinvested capital can compound faster internally than if distributed.","example":"A software company growing revenue 40% year over year might reinvest all operating cash flow into sales and engineering rather than paying a dividend, betting that expanding its customer base produces a much larger future earnings base."},{"heading":"Valuation Premium and the PEG Ratio","explanation":"Because growth investors pay for earnings expected in the future, growth stocks commonly trade at higher P/E ratios than the market average. The PEG ratio, P/E divided by expected earnings growth rate, helps judge whether a high multiple is reasonable relative to actual growth. A PEG near or below 1.0 is often viewed as reasonably valued.","example":"Company A trades at a P/E of 40 with 20% expected growth, PEG of 2.0. Company B trades at P/E of 25 with 25% expected growth, PEG of 1.0. Despite a lower raw P/E, Company B looks more reasonably valued relative to growth."},{"heading":"Risk and Reward Asymmetry","explanation":"Growth stocks carry more valuation in cash flows expected far in the future. When interest rates rise, the discount rate applied to those future cash flows rises too, reducing present value more than for near-term earners. This makes growth stocks especially sensitive to interest rate shifts, similar to duration risk in long bonds.","example":"When central bank policy shifts toward higher rates, growth-heavy indexes have historically shown larger valuation compression than value-oriented indexes, even without a change in near-term earnings outlook."},{"heading":"Genuine Growth vs Narrative-Driven Growth","explanation":"Genuine growth shows improving unit economics: expanding gross margins, falling customer acquisition cost, and a credible path to free cash flow. Narrative-driven growth leans on a compelling story with persistent, widening losses and no clear profitability timeline.","example":"Contrast a company whose losses narrow each year as margins improve, against one whose losses keep widening while management points mainly to future market size rather than near-term improvement."}]'::jsonb, 'In this illustrative scenario, with the S&P 500 around 5,800, a handful of mega-cap growth-oriented technology companies account for a historically large share of total index weight. This concentration means the index''s performance is more closely tied to growth-style sentiment and interest rate expectations than headline statistics alone suggest. This description is illustrative and educational, not a live market feed.', ARRAY['Growth investing targets companies expected to grow faster than average, often reinvesting earnings rather than paying dividends.','The PEG ratio helps contextualize a high P/E by dividing it by expected growth rate.','Growth stocks are especially sensitive to interest rate changes because more value depends on distant future cash flows.','Growth investing carries higher volatility and steeper drawdowns alongside greater upside potential.','Genuine growth is supported by improving unit economics; narrative-driven growth depends on continued optimism.']::text[], ARRAY['Paying up for growth without checking if the valuation is reasonable relative to that growth via PEG.','Ignoring interest rate sensitivity and being surprised by sharp drops on rate news.','Mistaking a compelling story for demonstrated improving fundamentals.','Concentrating a portfolio in a single high-growth theme.','Abandoning a sound growth position during a style rotation without checking if fundamentals actually changed.']::text[], 'Using your virtual portfolio, select a growth-oriented company and calculate its PEG ratio using its current P/E and expected earnings growth rate. Compare that to a value-oriented company and record which appears more reasonably valued.', 'Growth investing accepts a valuation premium and higher volatility for the potential of above-average compounding, but distinguishing durable growth from narrative-driven speculation is essential. Tools like PEG and interest rate awareness help keep growth investing grounded.', 50, 20
from lessons where slug = 'growth-investing';

with q_1 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 1, 'Which best defines growth investing?', 'a', 'Growth investors prioritize above-average expected growth and typically pay a valuation premium for it.', 'High dividends and below-book pricing describe income and value strategies; growth investing does not aim to minimize volatility.'
  from lessons where slug = 'growth-investing'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'Investing in companies expected to grow revenue and earnings faster than the market average, often accepting higher valuation multiples' from q_1
union all select id, 'b', 'Investing only in companies that pay high dividends' from q_1
union all select id, 'c', 'Investing exclusively in companies trading below book value' from q_1
union all select id, 'd', 'A strategy focused solely on minimizing portfolio volatility' from q_1;

with q_2 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 2, 'What does the PEG ratio measure?', 'a', 'PEG contextualizes a high P/E by dividing by expected growth rate.', 'PEG is unrelated to debt-to-equity or payout ratio, and uses growth rate, not gross earnings, as denominator.'
  from lessons where slug = 'growth-investing'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'The P/E ratio divided by the expected earnings growth rate' from q_2
union all select id, 'b', 'Price divided by gross earnings before tax' from q_2
union all select id, 'c', 'A measure of a company''s debt relative to equity' from q_2
union all select id, 'd', 'The percentage of earnings paid out as dividends' from q_2;

with q_3 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 3, 'Company A has P/E 40 and 20% growth (PEG 2.0). Company B has P/E 25 and 25% growth (PEG 1.0). Which appears more attractively valued relative to growth?', 'a', 'A lower PEG suggests a more reasonable price relative to growth.', 'Higher P/E alone doesn''t indicate quality; the PEG values show they are not equally valued.'
  from lessons where slug = 'growth-investing'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'Company B, because its PEG of 1.0 is lower than Company A''s 2.0' from q_3
union all select id, 'b', 'Company A, because its higher P/E indicates stronger quality' from q_3
union all select id, 'c', 'They are equally attractive' from q_3
union all select id, 'd', 'Company A, because higher P/E always signals better growth' from q_3;

with q_4 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 4, 'Why are growth stocks especially sensitive to rising interest rates?', 'a', 'A higher discount rate reduces the present value of distant cash flows more than near-term ones.', 'This is a valuation-math effect, not a debt-structure rule, direct revenue effect, or regulatory requirement.'
  from lessons where slug = 'growth-investing'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'More valuation rests on future cash flows, discounted more heavily when rates rise' from q_4
union all select id, 'b', 'Growth companies typically carry more short-term debt' from q_4
union all select id, 'c', 'Rising rates directly reduce a growth company''s revenue' from q_4
union all select id, 'd', 'Growth stocks are required to hold more cash during rate hikes' from q_4;

with q_5 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 5, 'What does total addressable market (TAM) refer to?', 'a', 'TAM estimates maximum revenue opportunity, used to gauge a company''s growth runway.', 'TAM is unrelated to AUM, tax metrics, or share authorization.'
  from lessons where slug = 'growth-investing'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'An estimate of the total revenue opportunity available if a company captured its entire relevant market' from q_5
union all select id, 'b', 'The total assets a company holds under management' from q_5
union all select id, 'c', 'A tax metric for comparing growth companies internationally' from q_5
union all select id, 'd', 'The total shares a company has authorized to issue' from q_5;

with q_6 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 6, 'Why do many growth companies reinvest earnings rather than pay dividends?', 'a', 'Reinvestment into high-return opportunities is often believed to compound faster than dividends.', 'No such regulation exists, growth companies can generate real cash flow, and payout ratio is relevant when comparing styles.'
  from lessons where slug = 'growth-investing'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'Reinvesting into high-return opportunities can compound faster than returning cash to shareholders' from q_6
union all select id, 'b', 'Growth companies are required by regulation to pay the highest dividends' from q_6
union all select id, 'c', 'Growth companies never generate any cash flow' from q_6
union all select id, 'd', 'Payout ratio has no relevance to growth investing' from q_6;

with q_7 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 7, 'How does growth stock risk generally contrast with value stock risk?', 'a', 'Growth prices lean on optimistic future expectations, prone to multiple compression, while value risk ties more to business deterioration.', 'The styles show different, not identical, risk characteristics, and growing earnings do not eliminate risk.'
  from lessons where slug = 'growth-investing'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'Growth stocks tend toward higher volatility and valuation-driven drawdowns, while value stocks are more sensitive to fundamental deterioration' from q_7
union all select id, 'b', 'Growth and value have identical risk in all environments' from q_7
union all select id, 'c', 'Value stocks are always riskier than growth stocks' from q_7
union all select id, 'd', 'Growth stocks carry no risk because earnings are growing' from q_7;

with q_8 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 8, 'What has historically been true about leadership between growth and value styles?', 'a', 'Extended periods of growth and value outperformance have historically alternated, tied to rates and economic conditions.', 'Neither style wins every year, and macro conditions show meaningful historical relationships to style leadership.'
  from lessons where slug = 'growth-investing'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'Leadership has historically rotated across cycles, often influenced by rates and economic conditions' from q_8
union all select id, 'b', 'Growth has outperformed value in every calendar year on record' from q_8
union all select id, 'c', 'Value has outperformed growth in every calendar year on record' from q_8
union all select id, 'd', 'Style leadership is entirely random with no relationship to macro conditions' from q_8;

with q_9 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 9, 'Which is a red flag of narrative-driven, rather than fundamentals-driven, growth?', 'a', 'Valuation depending on story rather than observable improving trends is more speculative.', 'Improving margins, falling acquisition cost, and real free cash flow are indicators of fundamentally sound growth, not narrative-driven.'
  from lessons where slug = 'growth-investing'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'Persistent, widening losses with no credible path to profitability, justified mainly by a compelling story' from q_9
union all select id, 'b', 'A steadily improving gross margin alongside slowing but positive revenue growth' from q_9
union all select id, 'c', 'A growing base of repeat customers with falling acquisition cost' from q_9
union all select id, 'd', 'Consistent free cash flow generation alongside reinvestment' from q_9;

with q_10 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 10, 'Why does diversification still matter within a growth-oriented allocation?', 'a', 'Spreading exposure across growth names reduces company-specific risk.', 'Concentrating in one stock maximizes risk; diversification principles apply within any style, including growth.'
  from lessons where slug = 'growth-investing'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'Concentrating in a single high-growth theme increases idiosyncratic risk' from q_10
union all select id, 'b', 'True growth investors should hold only one stock to maximize conviction' from q_10
union all select id, 'c', 'Diversification is unnecessary once classified as growth' from q_10
union all select id, 'd', 'Growth investing and diversification are mutually exclusive' from q_10;

-- ===== portfolio-rebalancing =====
insert into lesson_content (lesson_id, learning_outcomes, concepts, market_insight, key_takeaways, common_mistakes, portfolio_challenge, lesson_summary, xp_reward, coins_reward)
select id, ARRAY['Explain why a portfolio''s asset allocation drifts away from its target over time.','Describe the main rebalancing methods, including calendar-based and threshold-based approaches.','Evaluate the tax and cost tradeoffs of rebalancing in taxable accounts versus tax-advantaged accounts.','Explain how rebalancing enforces a disciplined pattern of trimming outperforming assets and adding to underperforming ones.','Apply rebalancing concepts to correct a sample portfolio that has drifted from its target allocation.']::text[], '[{"heading":"Why Allocations Drift","explanation":"A target asset allocation reflects a deliberate choice about risk and return. Because different asset classes rarely produce identical returns, the weights of a portfolio shift on their own as time passes, even without new contributions or withdrawals.","example":"A portfolio starting at 60% stocks and 40% bonds, after several years of stocks outperforming bonds, might drift to roughly 72% stocks and 28% bonds, even though the investor never actively chose to increase equity risk."},{"heading":"Rebalancing Methods","explanation":"Calendar-based rebalancing sets a fixed schedule, such as annually, and rebalances back to target regardless of drift. Threshold rebalancing monitors actual weights and triggers only when drift exceeds a set band, such as five percentage points. Hybrid approaches combine both.","example":"Using a calendar approach, an investor rebalances every January regardless of drift. Using a threshold approach with a five-point band, the same investor rebalances mid-year as soon as equity weight hits 65% or falls to 55%."},{"heading":"Costs, Taxes, and Practical Considerations","explanation":"Selling appreciated assets to fund a rebalance in a taxable account can trigger capital gains taxes, a cost that doesn''t arise in a tax-advantaged account. Many investors prefer to execute selling inside tax-advantaged accounts, and use new contributions to buy underweight classes in taxable accounts.","example":"An investor with both a taxable account and a 401(k) might do the selling of overweight stock funds inside the 401(k), while directing new taxable contributions toward underweight bond funds."},{"heading":"The Behavioral Discipline of Rebalancing","explanation":"Rebalancing enforces a systematic version of buying relatively cheap assets and selling relatively expensive ones, countering the tendency to chase recent performance. Because it is rules-based, it removes the need to predict which asset class will do best next.","example":"Following a period where equities strongly outperformed bonds, a disciplined rebalancing rule would direct trimming equities and adding bonds, even though it feels uncomfortable to move away from the better performer."}]'::jsonb, 'In this illustrative scenario, with the S&P 500 near 5,800 after a multi-year period of equities outperforming high-quality bonds, many investors who set a target allocation years ago may now find their portfolios more equity-heavy than intended. This is a common setup for the kind of decision rebalancing rules address, and it is not a live data feed or a directive to trade.', ARRAY['Asset allocations drift over time because different asset classes rarely produce identical returns.','Calendar-based rebalancing follows a fixed schedule; threshold-based triggers based on actual drift.','Rebalancing by selling appreciated assets can trigger capital gains taxes in taxable accounts.','Directing new contributions toward underweight asset classes can rebalance without selling.','Rebalancing enforces trimming recent outperformers and adding to underperformers, countering performance-chasing.']::text[], ARRAY['Never rebalancing, allowing risk level to drift far from intended.','Rebalancing so frequently that costs and taxes outweigh the benefit.','Selling appreciated assets in a taxable account without considering the tax cost.','Feeling reluctant to trim a recent strong performer even when a rule calls for it.','Treating a target allocation as permanent and never revisiting whether it still fits current goals.']::text[], 'Review your virtual portfolio''s current allocation against its original target. If it has drifted by more than a few percentage points, record what trades or redirected contributions would restore the target, and estimate whether a taxable or tax-advantaged account would be more efficient.', 'Rebalancing is a simple, rules-based discipline that keeps a portfolio''s actual risk aligned with its intended risk, while enforcing systematic buying low and selling high. The details of how and where to rebalance matter considerably for keeping costs and taxes in check.', 50, 20
from lessons where slug = 'portfolio-rebalancing';

with q_1 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 1, 'Why do portfolio allocations drift away from their target weights over time?', 'a', 'Higher-returning assets mechanically grow to a larger percentage, shifting the portfolio from target.', 'Brokers don''t auto-reallocate, drift occurs without new contributions, and allocations do shift over time.'
  from lessons where slug = 'portfolio-rebalancing'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'Different asset classes produce different returns, so better performers grow to represent a larger share' from q_1
union all select id, 'b', 'Brokers automatically change your allocation every quarter' from q_1
union all select id, 'c', 'Drift only happens if you make new contributions' from q_1
union all select id, 'd', 'Asset allocations never actually change once set' from q_1;

with q_2 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 2, 'What is calendar-based rebalancing?', 'a', 'Calendar-based rebalancing uses a fixed review date regardless of drift amount.', 'No connection to holidays or tax deadlines, and it is periodic, not continuous.'
  from lessons where slug = 'portfolio-rebalancing'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'Rebalancing on a fixed schedule regardless of how far the portfolio has drifted' from q_2
union all select id, 'b', 'Rebalancing only when a specific holiday occurs' from q_2
union all select id, 'c', 'A method that rebalances continuously multiple times per day' from q_2
union all select id, 'd', 'Rebalancing based solely on the tax filing deadline' from q_2;

with q_3 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 3, 'What is threshold, or tolerance-band, rebalancing?', 'a', 'Threshold rebalancing triggers based on drift beyond a tolerance band, independent of timing.', 'It depends directly on weights, not a daily schedule, and does not prohibit selling.'
  from lessons where slug = 'portfolio-rebalancing'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'Rebalancing whenever an asset class deviates from target by more than a set percentage, regardless of date' from q_3
union all select id, 'b', 'Rebalancing that occurs automatically every trading day' from q_3
union all select id, 'c', 'A method that ignores current portfolio weights entirely' from q_3
union all select id, 'd', 'A rule that forbids ever selling an appreciated asset class' from q_3;

with q_4 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 4, 'What is a key tax consequence of rebalancing in a taxable brokerage account?', 'a', 'Trimming an appreciated position in a taxable account realizes a taxable capital gain.', 'Rebalancing isn''t tax-free in taxable accounts, doesn''t eliminate future liability, and both stocks and bonds can trigger taxable gains.'
  from lessons where slug = 'portfolio-rebalancing'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'Selling appreciated assets can trigger capital gains taxes, unlike in a tax-advantaged account' from q_4
union all select id, 'b', 'Rebalancing is always completely tax-free in every account type' from q_4
union all select id, 'c', 'Rebalancing eliminates all future tax liability on assets sold' from q_4
union all select id, 'd', 'Only bonds trigger taxes when sold, never stocks' from q_4;

with q_5 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 5, 'How can new contributions and dividends help rebalance a portfolio?', 'a', 'Steering new cash toward underweight classes gradually restores target weights without triggering sales.', 'Directing cash at current weights would reinforce drift; dividends are a common rebalancing tool usable in any account type.'
  from lessons where slug = 'portfolio-rebalancing'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'By directing new cash toward underweight asset classes, restoring balance without selling' from q_5
union all select id, 'b', 'New contributions must always be split according to current weights' from q_5
union all select id, 'c', 'Dividends cannot be used for rebalancing' from q_5
union all select id, 'd', 'This approach only works in taxable accounts' from q_5;

with q_6 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 6, 'What is the key behavioral benefit of a disciplined rebalancing rule?', 'a', 'Rebalancing enforces buying relatively cheap and trimming relatively expensive assets.', 'Rebalancing doesn''t guarantee gains, remove need for review, or eliminate market risk.'
  from lessons where slug = 'portfolio-rebalancing'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'It forces selling some outperformers and buying underperformers, countering the tendency to chase winners' from q_6
union all select id, 'b', 'It guarantees the portfolio will never decline in value' from q_6
union all select id, 'c', 'It removes the need to ever review the portfolio again' from q_6
union all select id, 'd', 'It eliminates all investment risk from the portfolio' from q_6;

with q_7 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 7, 'What is the main cost tradeoff in choosing how often to rebalance?', 'a', 'Frequent rebalancing keeps target close but accumulates costs; infrequent reduces costs but risks drift.', 'Frequency involves a genuine tradeoff, affecting both costs and how closely the portfolio tracks target.'
  from lessons where slug = 'portfolio-rebalancing'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'Rebalancing too often raises costs and taxes; too infrequently lets drift grow' from q_7
union all select id, 'b', 'There is no tradeoff; more frequent rebalancing is always better' from q_7
union all select id, 'c', 'Rebalancing frequency has no effect on costs or risk' from q_7
union all select id, 'd', 'Less frequent rebalancing always produces higher after-tax returns' from q_7;

with q_8 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 8, 'How does rebalancing help maintain a portfolio''s intended diversification?', 'a', 'Without rebalancing, strong performers can dominate risk, undermining intended diversification.', 'Diversification and rebalancing are directly connected; rebalancing reduces, not increases, concentration.'
  from lessons where slug = 'portfolio-rebalancing'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'It prevents a portfolio from becoming unintentionally concentrated in a recently strong-performing asset class' from q_8
union all select id, 'b', 'It has no relationship to diversification, only returns' from q_8
union all select id, 'c', 'It always increases concentration in the best performer' from q_8
union all select id, 'd', 'Diversification is irrelevant once initial allocation is chosen' from q_8;

with q_9 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 9, 'What is a key rebalancing advantage of tax-advantaged accounts like 401(k)s and IRAs?', 'a', 'Gains inside these accounts aren''t taxed as realized, making them efficient for the selling side of a rebalance.', 'These accounts permit rebalancing without immediate tax, and there''s no daily-rebalancing mandate.'
  from lessons where slug = 'portfolio-rebalancing'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'Trades can be rebalanced freely without triggering capital gains taxes' from q_9
union all select id, 'b', 'Tax-advantaged accounts prohibit rebalancing entirely' from q_9
union all select id, 'c', 'Rebalancing in a 401(k) still requires paying capital gains tax immediately' from q_9
union all select id, 'd', 'Tax-advantaged accounts require rebalancing daily by law' from q_9;

with q_10 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 10, 'A 60/40 portfolio has drifted to 72/28 after a strong equity run. What does rebalancing require?', 'a', 'Restoring 60/40 requires trimming overweight stocks and adding to underweight bonds.', 'Buying more of the overweight asset deepens drift; neither leaving it permanently nor moving to cash reflects standard rebalancing.'
  from lessons where slug = 'portfolio-rebalancing'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'Selling a portion of stocks and buying bonds to bring the allocation back toward 60/40' from q_10
union all select id, 'b', 'Selling bonds and buying more stocks to reinforce the trend' from q_10
union all select id, 'c', 'Leaving the portfolio at 72/28 since strong performance should never be disturbed' from q_10
union all select id, 'd', 'Liquidating the entire portfolio and holding cash' from q_10;

-- ===== long-term-wealth-building =====
insert into lesson_content (lesson_id, learning_outcomes, concepts, market_insight, key_takeaways, common_mistakes, portfolio_challenge, lesson_summary, xp_reward, coins_reward)
select id, ARRAY['Explain the mathematics of compounding and why a longer time horizon is one of the most powerful levers in building wealth.','Describe why remaining invested through full market cycles has historically mattered more than attempting to time entries and exits.','Synthesize diversification, asset allocation, rebalancing, and behavioral discipline into a coherent long-term investment strategy.','Explain how tax efficiency and cost minimization compound alongside investment returns over time.','Construct a personal framework for periodically reviewing and adjusting a long-term plan without abandoning it in reaction to short-term noise.']::text[], '[{"heading":"The Mathematics of Compounding Over Decades","explanation":"Compounding occurs when each period''s growth is calculated on the accumulated total, including all prior growth. Over multiple decades this becomes the dominant driver of an ending balance. Because the growth curve accelerates, extra years added at the beginning of an investing horizon tend to matter far more than the same years added at the end.","example":"Investing $500 per month starting at age 25 to 65, at 7% average annual return, accumulates to a substantially larger balance than starting the same contribution at age 35 for 30 years, since the earliest contributions have ten more years to compound."},{"heading":"Staying Invested Through Market Cycles","explanation":"Equity markets move through repeated cycles, and the exact timing of the largest gains is notoriously difficult to predict, since the strongest days often cluster near volatile periods, sometimes shortly after sharp declines. Missing even a handful of the market''s best days over decades can meaningfully reduce total returns compared to staying fully invested.","example":"An investor who remained fully invested over a multi-decade span earns meaningfully more than an otherwise identical investor who was out of the market for only the ten best-performing days across that span."},{"heading":"Synthesizing a Personal Long-Term Strategy","explanation":"A durable long-term strategy combines an asset allocation suited to goals and risk tolerance, a rebalancing discipline, tax-aware account choices, and attention to costs. Writing these choices down in an Investment Policy Statement provides a stable reference point during periods of market stress.","example":"A hypothetical investor''s Investment Policy Statement might specify a 30-year retirement goal, 80/20 stock/bond target, a five-point rebalancing band, low-cost index funds, and holding taxable bonds in tax-advantaged accounts."},{"heading":"Adapting Without Abandoning the Plan","explanation":"A long-term plan should adapt to genuine changes in circumstances, not react to short-term market movements. A glide path, the gradual shift of allocation from equities toward bonds as a target date approaches, builds planned change into a strategy in advance.","example":"An investor following a glide path might hold 90% stocks and 10% bonds twenty years before retirement, gradually shifting toward 50/50 by the retirement date, with each shift scheduled in advance rather than triggered by headlines."}]'::jsonb, 'In this illustrative scenario, with the S&P 500 around the 5,800 level, it is worth remembering that this specific number will look different by the time it is read. The broader lesson is that a long-term strategy is built to function reasonably well across a wide range of starting index levels and market conditions, precisely because no one can reliably predict what comes next. This description is illustrative and educational only, not a live market feed.', ARRAY['Compounding accelerates over time, making the years closest to the start of an investing horizon disproportionately valuable.','Missing just the market''s best days, which often cluster near volatile periods, can meaningfully reduce long-term returns.','A durable long-term strategy combines diversification, asset allocation, rebalancing, tax efficiency, and behavioral discipline.','An Investment Policy Statement provides a stable, written reference point during periods of market stress.','Plans should adapt to genuine changes in goals or risk tolerance, not to short-term market noise.']::text[], ARRAY['Waiting for a perceived perfect entry point and delaying investing for years.','Exiting the market during a downturn and attempting to time re-entry.','Focusing on a single year''s return or index level as a signal to abandon a long-term plan.','Overlooking the cumulative, compounding cost of fees and taxes across decades.','Confusing a genuine change in circumstances with a reaction to short-term market movements.']::text[], 'Draft a one-page Investment Policy Statement for your virtual portfolio, including time horizon, target allocation, rebalancing rule, and at least one tax or cost consideration, then compare it against your current virtual holdings.', 'This lesson closes the Advanced phase by bringing together diversification, valuation, behavioral discipline, and tax and cost awareness into a single, durable long-term framework built on the power of compounding and staying invested through full market cycles. The specific tactics matter less than the consistency with which they are combined and followed over the years ahead.', 50, 20
from lessons where slug = 'long-term-wealth-building';

with q_1 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 1, 'Why is a long time horizon one of the most powerful factors in building wealth through compounding?', 'a', 'Compounding means each period''s growth applies to a base including prior gains, building over time.', 'Compounding isn''t a tax mechanism, returns aren''t guaranteed at a fixed rate, and inflation works against compounding.'
  from lessons where slug = 'long-term-wealth-building'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'Returns are earned on previously accumulated gains, so growth accelerates the longer money remains invested' from q_1
union all select id, 'b', 'Tax rates fall automatically the longer an asset is held' from q_1
union all select id, 'c', 'Share prices always increase at a fixed, guaranteed rate over time' from q_1
union all select id, 'd', 'Inflation reduces the effect of compounding the longer money is invested' from q_1;

with q_2 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 2, 'An investor starting $500/month at 25 for 40 years is compared to starting at 35 for 30 years at the same return. Who ends with meaningfully more, and why?', 'a', 'An extra decade near the start lets early gains compound over many more years.', 'Starting later doesn''t produce a larger balance, the gap is not identical, and starting earlier provides a real compounding benefit.'
  from lessons where slug = 'long-term-wealth-building'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'The investor starting at 25, because an extra decade of compounding produces a disproportionately larger balance' from q_2
union all select id, 'b', 'The investor starting at 35, because starting later always yields more' from q_2
union all select id, 'c', 'Both end with identical balances' from q_2
union all select id, 'd', 'Neither benefits from starting earlier' from q_2;

with q_3 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 3, 'What is sequence of returns risk?', 'a', 'Withdrawing during a downturn locks in losses on a larger share of the remaining balance.', 'This concerns withdrawal timing, not revenue patterns, mandated selling order, or dividend sequencing.'
  from lessons where slug = 'long-term-wealth-building'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'The risk that poor returns early in retirement withdrawals can significantly affect how long a portfolio lasts' from q_3
union all select id, 'b', 'The risk that a company''s revenue does not grow every quarter' from q_3
union all select id, 'c', 'A rule requiring investors to sell assets in a specific sequence' from q_3
union all select id, 'd', 'The risk that dividends are paid in an unpredictable order' from q_3;

with q_4 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 4, 'What do illustrative long-term studies commonly show about missing the market''s best days?', 'a', 'Missing just a handful of best days can meaningfully reduce ending returns versus staying fully invested.', 'The effect is significant, best days often cluster near volatile periods, and missing good versus bad days has very different effects.'
  from lessons where slug = 'long-term-wealth-building'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'Missing even a small number of best days over a long period can substantially reduce long-term returns' from q_4
union all select id, 'b', 'Missing the market''s best days has no measurable effect' from q_4
union all select id, 'c', 'The market''s best days always occur during calm periods, making them easy to predict' from q_4
union all select id, 'd', 'Missing good days and bad days produce identical effects' from q_4;

with q_5 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 5, 'What is the purpose of an Investment Policy Statement?', 'a', 'An IPS records goals and rules in advance, providing a stable reference to prevent reactive decisions.', 'It is not a regulatory filing, broker guarantee, or tax form, but a self-authored planning tool.'
  from lessons where slug = 'long-term-wealth-building'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'A written document outlining goals, target allocation, and rebalancing rules to guide decisions consistently' from q_5
union all select id, 'b', 'A government filing required before opening a brokerage account' from q_5
union all select id, 'c', 'A guarantee issued by a broker promising a minimum return' from q_5
union all select id, 'd', 'A tax form filed annually with gains and losses' from q_5;

with q_6 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 6, 'What does account location refer to in tax-efficient investing?', 'a', 'Deliberately placing higher-tax assets in tax-sheltered accounts can raise after-tax returns.', 'Account location refers to asset placement, not a firm''s address, and different assets are taxed quite differently by account type.'
  from lessons where slug = 'long-term-wealth-building'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'Placing tax-inefficient assets in tax-advantaged accounts and tax-efficient assets in taxable accounts' from q_6
union all select id, 'b', 'The physical geographic location of a brokerage''s headquarters' from q_6
union all select id, 'c', 'A rule stating tax efficiency has no relationship to account type' from q_6
union all select id, 'd', 'The idea that all asset types are taxed identically regardless of account' from q_6;

with q_7 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 7, 'Why can a small difference in expense ratio matter over a multi-decade horizon?', 'a', 'Fees compound negatively over decades just as returns compound positively.', 'Fee effects compound over time rather than being isolated, ratios vary across funds, and higher fees reduce net returns.'
  from lessons where slug = 'long-term-wealth-building'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'Fees are deducted every year, so a small difference compounds into a substantial gap over decades' from q_7
union all select id, 'b', 'Expense ratios only matter in the single year charged' from q_7
union all select id, 'c', 'Expense ratios are identical across all funds by regulation' from q_7
union all select id, 'd', 'A higher expense ratio always corresponds to higher net returns' from q_7;

with q_8 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 8, 'What does long-term historical evidence suggest about staying invested versus market timing?', 'a', 'Because turning points are unpredictable and gains cluster near volatile periods, staying invested has been more dependable.', 'Reliable timing skill hasn''t been consistently demonstrated, watching news doesn''t remove timing risk, and staying invested has historically supported returns.'
  from lessons where slug = 'long-term-wealth-building'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'Consistently timing entries and exits has proven extremely difficult, making a stay-the-course approach more reliable for most investors' from q_8
union all select id, 'b', 'Investors have demonstrated a reliable, repeatable ability to time markets over long periods' from q_8
union all select id, 'c', 'Market timing carries no risk if you watch financial news closely' from q_8
union all select id, 'd', 'Staying invested through downturns has been shown to reduce long-term returns compared to timing' from q_8;

with q_9 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 9, 'What is a glide path in target-date investing?', 'a', 'A glide path systematically reduces equity exposure as a target date approaches, reflecting shrinking time horizon.', 'The concept involves changing, not fixed, allocation, has nothing to do with intraday trading, and isn''t a legal mandate.'
  from lessons where slug = 'long-term-wealth-building'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'A predetermined, gradual shift in allocation from equities toward bonds as a target date approaches' from q_9
union all select id, 'b', 'A fixed allocation that never changes regardless of age or goal' from q_9
union all select id, 'c', 'A day-trading technique for timing entries within a session' from q_9
union all select id, 'd', 'A legal requirement that retirement accounts hold only stocks' from q_9;

with q_10 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 10, 'Which best captures a durable long-term wealth-building strategy?', 'a', 'A durable strategy integrates diversification, rebalancing, tax/cost efficiency, and behavioral discipline together.', 'Chasing last year''s winner, switching styles reactively, and waiting in cash are the reactive behaviors the frameworks are designed to help avoid.'
  from lessons where slug = 'long-term-wealth-building'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'Combining a diversified, cost-efficient allocation with disciplined rebalancing, tax-aware account use, and behavioral consistency through market cycles' from q_10
union all select id, 'b', 'Concentrating the entire portfolio in whichever single strategy produced the best returns last year' from q_10
union all select id, 'c', 'Frequently switching between value, growth, and momentum to chase current outperformance' from q_10
union all select id, 'd', 'Avoiding any allocation decision and holding only cash until a clearly favorable entry point' from q_10;

-- ===== financial-statements =====
insert into lesson_content (lesson_id, learning_outcomes, concepts, market_insight, key_takeaways, common_mistakes, portfolio_challenge, lesson_summary, xp_reward, coins_reward)
select id, ARRAY['Explain the purpose of the three core financial statements: the income statement, balance sheet, and cash flow statement','Trace the path from revenue to net income and identify gross, operating, and net profit margins','Read a balance sheet using the equation Assets = Liabilities + Shareholders'' Equity','Explain why a profitable company can still run short on cash, using the cash flow statement','Identify a handful of line items investors scan first when judging a company''s financial health']::text[], '[{"heading":"The Income Statement: Revenue to Net Income","explanation":"The income statement (also called the profit and loss statement, or P&L) shows how much money a company made and spent over a period of time, usually a quarter or a year. It starts with revenue (total sales) and works down through costs in stages. First, cost of goods sold (COGS) is subtracted to get gross profit. Then operating expenses like salaries, marketing, and R&D are subtracted to get operating income. Finally, interest, taxes, and other items are subtracted to arrive at net income, often called ''the bottom line.'' Each stage tells you something different: gross profit shows how efficiently a company produces what it sells, operating income shows how well it runs its core business, and net income shows what''s left for shareholders after everything.","example":"Imagine a company that sells $10,000,000 in products (revenue). It costs $6,000,000 to make those products (COGS), leaving $4,000,000 in gross profit (a 40% gross margin). Operating expenses like salaries and marketing eat up $2,500,000, leaving $1,500,000 in operating income. After $300,000 in interest and taxes, the company is left with $1,200,000 in net income, a 12% net margin. An investor comparing this to a competitor with the same $10M in revenue but only $600,000 in net income would want to understand why one company converts sales into profit twice as efficiently."},{"heading":"The Balance Sheet: A Snapshot of Financial Position","explanation":"While the income statement covers a period of time, the balance sheet is a snapshot at a single moment. It follows the accounting equation: Assets = Liabilities + Shareholders'' Equity. Assets are what the company owns (cash, inventory, equipment, buildings), split into current assets (convertible to cash within a year, like cash and receivables) and non-current assets (longer-term, like property or equipment). Liabilities are what the company owes (loans, accounts payable, bonds), also split into current and long-term. Shareholders'' equity is the residual value that belongs to owners after debts are paid, effectively the company''s ''net worth.'' Investors use the balance sheet to judge financial cushion: how much debt a company carries relative to its assets and equity, and whether it holds enough current assets to cover near-term obligations.","example":"A company reports $50,000,000 in total assets, $20,000,000 in total liabilities, and therefore $30,000,000 in shareholders'' equity. If its current assets are $15,000,000 and current liabilities are $8,000,000, its current ratio is 1.875, meaning it has almost twice the short-term assets needed to cover short-term debts. A rival with $5,000,000 in current assets against $8,000,000 in current liabilities (a current ratio below 1) would raise a flag about short-term liquidity, even if its long-term picture looks fine."},{"heading":"The Cash Flow Statement: Following the Actual Cash","explanation":"Net income is an accounting figure, not necessarily cash in the bank, because it includes non-cash items (like depreciation) and revenue that may not have been collected yet (like unpaid customer invoices). The cash flow statement reconciles this by tracking actual cash movements in three sections: operating activities (cash from core business operations), investing activities (cash spent on or received from long-term assets, like buying equipment or selling a division), and financing activities (cash from borrowing, repaying debt, issuing stock, or paying dividends). Investors pay close attention to operating cash flow because it reveals whether a company''s reported profits are backed by real cash generation.","example":"A company reports $5,000,000 in net income, which looks healthy. But its cash flow statement shows operating cash flow of only $500,000, because $4,000,000 of its ''sales'' are sitting unpaid in accounts receivable and inventory is piling up. Meanwhile it''s spending $3,000,000 in investing activities and borrowing $2,000,000 in financing activities just to stay afloat. An investor who only read the income statement would miss that this company''s reported profit isn''t translating into real cash."},{"heading":"Revenue vs. Profit: Why the Difference Matters","explanation":"Revenue (the ''top line'') is the total amount of money a company brings in from sales before any costs are subtracted. Profit, in its various forms (gross, operating, net), is what remains after costs. A company can grow revenue rapidly while losing money, or grow revenue slowly while being highly profitable. Investors track margins, profit expressed as a percentage of revenue, to compare efficiency across companies of different sizes. Gross margin shows production efficiency, operating margin shows overall business efficiency, and net margin shows the final take-home rate after everything, including interest and taxes.","example":"Company A has $100,000,000 in revenue and a 5% net margin, producing $5,000,000 in net income. Company B has only $40,000,000 in revenue but a 20% net margin, producing $8,000,000 in net income. Despite having less than half the revenue, Company B is more profitable in absolute dollars and far more efficient at converting sales into profit, information an investor would miss by looking at revenue alone."}]'::jsonb, 'As earnings season rolls around, with the S&P 500 hovering near the 5,800 level, this is exactly when financial statement literacy pays off. Picture an illustrative mid-cap retailer that reports quarterly revenue up 12% year-over-year, a headline that sounds great and briefly pushes the stock higher in early trading. But a closer read of its cash flow statement shows operating cash flow actually declined because unsold inventory piled up on the balance sheet. Investors who dig past the income statement''s top line often catch this kind of divergence before the market fully reprices it, which is why professional analysts always read all three statements together rather than reacting to a single headline number.', ARRAY['The income statement shows profitability over a period, moving from revenue down to net income through several margin stages','The balance sheet is a snapshot showing Assets = Liabilities + Shareholders'' Equity at one point in time','The cash flow statement reveals whether reported profit is backed by real cash, split into operating, investing, and financing activities','A company can be profitable on paper (net income) while struggling with cash flow, and vice versa','Comparing margins (gross, operating, net) as percentages of revenue is more useful than comparing raw profit dollars across companies']::text[], ARRAY['Judging a company''s health from revenue growth alone without checking whether profit or cash flow is growing too','Assuming net income and cash in the bank are the same thing','Ignoring the balance sheet and missing warning signs like rising debt or shrinking current assets','Comparing two companies'' profit in raw dollars instead of as margins, which distorts comparisons across different company sizes','Reacting to a single headline figure (like revenue) without reading the full set of three statements together']::text[], 'In your virtual $1,000 portfolio, pick one stock you hold (or are watching) and look up its most recent income statement, balance sheet, and cash flow statement on the Market tab. Calculate its net margin (net income divided by revenue) and compare its operating cash flow to its net income. Note whether the two roughly agree or diverge, and jot down what that might suggest about the quality of its reported earnings.', 'Financial statements are the raw material of fundamental investing: the income statement shows profitability, the balance sheet shows financial position, and the cash flow statement shows whether profit is backed by real cash. Reading all three together, rather than fixating on one headline number, gives a far more complete and reliable picture of a company''s financial health.', 50, 20
from lessons where slug = 'financial-statements';

with q_1 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 1, 'Which financial statement shows a company''s revenues, expenses, and net income over a specific period of time?', 'b', 'The income statement (also called the profit and loss statement) reports revenues, expenses, and the resulting net income or loss over a period such as a quarter or year.', 'The income statement is the one that covers a period of time and ends with net income. The balance sheet is a snapshot at a single point in time, and the cash flow statement tracks cash movements rather than accrual-based revenue and expenses.'
  from lessons where slug = 'financial-statements'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'Balance sheet' from q_1
union all select id, 'b', 'Income statement' from q_1
union all select id, 'c', 'Statement of retained earnings' from q_1
union all select id, 'd', 'Cash flow statement' from q_1;

with q_2 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 2, 'The balance sheet is best described as which of the following?', 'b', 'The balance sheet captures what a company owns (assets), what it owes (liabilities), and the residual value to shareholders (equity) as of a specific date.', 'Unlike the income statement or cash flow statement, which cover a period of time, the balance sheet is a point-in-time snapshot showing assets, liabilities, and equity.'
  from lessons where slug = 'financial-statements'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'A running total of cash inflows and outflows over the year' from q_2
union all select id, 'b', 'A snapshot of assets, liabilities, and equity at a single point in time' from q_2
union all select id, 'c', 'A forecast of future earnings growth' from q_2
union all select id, 'd', 'A summary of dividends paid to shareholders' from q_2;

with q_3 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 3, 'In the fundamental accounting equation, what does Assets = Liabilities + Equity represent?', 'b', 'This equation shows that a company''s resources (assets) are funded through a combination of obligations to creditors (liabilities) and ownership claims (equity), and the two sides must always balance.', 'The equation is a balance sheet identity: assets are always financed by some mix of debt (liabilities) and shareholder capital (equity), which is why the two sides always balance.'
  from lessons where slug = 'financial-statements'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'Total revenue must equal total expenses' from q_3
union all select id, 'b', 'Everything a company owns is financed either by debt or by shareholders'' claims' from q_3
union all select id, 'c', 'Cash inflows must equal cash outflows' from q_3
union all select id, 'd', 'Net income must equal free cash flow' from q_3;

with q_4 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 4, 'Which of the three main sections of the cash flow statement reports cash generated from a company''s core business operations?', 'c', 'Cash flow from operating activities reflects cash generated or used by the company''s primary business, such as collecting from customers and paying suppliers and employees.', 'Operating activities is the correct section for core business cash flow; investing activities covers things like buying equipment or securities, and financing activities covers debt and equity transactions such as loans or dividends.'
  from lessons where slug = 'financial-statements'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'Investing activities' from q_4
union all select id, 'b', 'Financing activities' from q_4
union all select id, 'c', 'Operating activities' from q_4
union all select id, 'd', 'Retained earnings' from q_4;

with q_5 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 5, 'A company buys new manufacturing equipment. Under which section of the cash flow statement would this purchase typically appear?', 'b', 'Purchases of long-term assets like equipment, property, or securities are classified as investing activities because they involve investing in the company''s future capacity.', 'Capital expenditures such as buying equipment fall under investing activities, not operating activities (day-to-day business) or financing activities (debt and equity transactions).'
  from lessons where slug = 'financial-statements'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'Operating activities' from q_5
union all select id, 'b', 'Investing activities' from q_5
union all select id, 'c', 'Financing activities' from q_5
union all select id, 'd', 'Income statement' from q_5;

with q_6 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 6, 'What does ''net income'' on the income statement represent?', 'b', 'Net income, often called the ''bottom line,'' is what remains after subtracting all costs, interest, and taxes from total revenue.', 'Net income is a profitability measure equal to revenue minus all expenses; it is not the same as the company''s cash balance or asset value, which are shown elsewhere on the balance sheet.'
  from lessons where slug = 'financial-statements'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'Total cash the company holds at year-end' from q_6
union all select id, 'b', 'Revenue minus all expenses, including taxes and interest' from q_6
union all select id, 'c', 'The market value of the company''s assets' from q_6
union all select id, 'd', 'Total dividends paid to shareholders' from q_6;

with q_7 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 7, 'Why can a company report positive net income but still have negative cash flow from operations?', 'b', 'Under accrual accounting, sales made on credit count as revenue immediately even though the cash hasn''t been collected yet, which can create a gap between reported profit and actual cash generated.', 'The disconnect arises from accrual accounting: revenue and expenses are booked when earned or incurred, not when cash actually moves, so a profitable company can still show weak or negative operating cash flow, for example due to slow customer collections or rising inventory.'
  from lessons where slug = 'financial-statements'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'Because net income and operating cash flow are always identical' from q_7
union all select id, 'b', 'Because accrual accounting recognizes revenue and expenses when earned or incurred, not necessarily when cash changes hands' from q_7
union all select id, 'c', 'Because dividends are subtracted from net income but not from cash flow' from q_7
union all select id, 'd', 'Because the balance sheet overstates liabilities' from q_7;

with q_8 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 8, 'On the balance sheet, which of the following is classified as a liability?', 'c', 'Accounts payable represents money the company owes to suppliers, making it a liability.', 'Liabilities are obligations owed to others, like accounts payable. Cash and accounts receivable are assets, while retained earnings is part of shareholders'' equity.'
  from lessons where slug = 'financial-statements'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'Accounts receivable' from q_8
union all select id, 'b', 'Retained earnings' from q_8
union all select id, 'c', 'Accounts payable' from q_8
union all select id, 'd', 'Cash and equivalents' from q_8;

with q_9 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 9, 'What does the financing activities section of the cash flow statement typically capture?', 'b', 'Financing activities reflect how a company raises and returns capital, including issuing or repaying debt, issuing stock, buying back shares, and paying dividends.', 'Financing activities relate to how the company funds itself and returns capital to investors, such as through debt, stock issuance, buybacks, or dividends, whereas product sales fall under operating activities and asset purchases fall under investing activities.'
  from lessons where slug = 'financial-statements'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'Cash from selling products to customers' from q_9
union all select id, 'b', 'Cash from issuing debt or stock, and cash used to repay debt or pay dividends' from q_9
union all select id, 'c', 'Cash used to purchase a competitor''s factory' from q_9
union all select id, 'd', 'Depreciation expense on equipment' from q_9;

with q_10 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 10, 'An investor comparing two companies notices Company A has strong net income but weak free cash flow, while Company B has similar net income and strong free cash flow. What is the most likely reason for reviewing all three financial statements together rather than the income statement alone?', 'b', 'Reviewing all three statements together gives a fuller picture: the income statement shows profitability, but the balance sheet reveals financial health and the cash flow statement shows whether that reported profit is actually converting into cash.', 'Net income can be influenced by non-cash accounting items and doesn''t show whether the company is actually generating cash, carrying rising debt, or building up receivables/inventory, which is why analysts cross-check the income statement against the balance sheet and cash flow statement.'
  from lessons where slug = 'financial-statements'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'The income statement is legally required but does not need to be accurate' from q_10
union all select id, 'b', 'Net income alone can mask underlying issues like heavy capital spending, rising receivables, or aggressive accounting that only the balance sheet and cash flow statement reveal' from q_10
union all select id, 'c', 'The balance sheet always overrides the income statement in importance' from q_10
union all select id, 'd', 'Cash flow statements are optional for public companies' from q_10;

-- ===== valuation =====
insert into lesson_content (lesson_id, learning_outcomes, concepts, market_insight, key_takeaways, common_mistakes, portfolio_challenge, lesson_summary, xp_reward, coins_reward)
select id, ARRAY['Distinguish between a company''s intrinsic value and its current market price','Explain the conceptual logic behind discounted cash flow (DCF) valuation','Explain how relative valuation compares a company to similar peers using common multiples','Describe why valuation is inherently an estimate, and what ''margin of safety'' means','Identify why growth and risk assumptions can lead different investors to very different valuations for the same company']::text[], '[{"heading":"Intrinsic Value vs. Market Price","explanation":"Every publicly traded stock has a market price, whatever the last trade happened to be, driven in the moment by supply, demand, and sentiment. Intrinsic value is different: it''s an estimate of what a company is actually worth based on its underlying business, its assets, earnings power, and future cash-generating potential. The two don''t have to match. A stock''s market price can trade above, below, or roughly in line with analysts'' estimates of its intrinsic value, and the gap between them is exactly what value-oriented investors try to identify and exploit. Because intrinsic value depends on assumptions about the future, it is always an estimate, not a precise, provable number.","example":"Suppose analysts estimate a company''s intrinsic value at around $80 per share based on its expected future cash flows, but the stock currently trades at $60. A value investor might see this $20 gap as an opportunity, believing the market is temporarily underpricing the business. If the stock later rises toward $80 as more investors recognize the same value, or if the company''s actual performance confirms the higher earnings assumptions, the gap closes. But if the original $80 estimate was based on overly optimistic assumptions, the price may simply stay near $60."},{"heading":"Absolute Valuation: Discounted Cash Flow (DCF)","explanation":"A discounted cash flow model estimates a company''s intrinsic value by projecting how much cash it will generate in future years and then converting those future dollars into today''s dollars, since a dollar received five years from now is worth less than a dollar in hand today. This conversion is called discounting, and the rate used to discount reflects the riskiness of the cash flows, riskier businesses use a higher discount rate. Add up all the discounted future cash flows, and you get an estimate of what the entire business is worth today. DCF is powerful because it''s grounded in fundamentals rather than what other investors are paying, but it''s highly sensitive to the growth rate and discount rate assumptions plugged in.","example":"A simplified model might project a company will generate $10 million in free cash flow next year, growing 5% annually, discounted at a 9% rate to reflect moderate risk. Summing the discounted value of all future years'' cash flows might produce an estimated business value of $250 million. If that company has 10 million shares outstanding, the DCF implies a fair value of roughly $25 per share. Nudge the growth assumption up to 7% or the discount rate down to 7%, and that estimate could easily jump to $30 or more, illustrating how sensitive DCF outputs are to input assumptions."},{"heading":"Relative Valuation: Comparing Multiples Across Peers","explanation":"Rather than projecting a company''s cash flows from scratch, relative valuation asks: how is this company priced compared to similar companies? Investors compute valuation multiples, ratios like price-to-earnings, price-to-book, or enterprise value-to-EBITDA, for a company and its closest peers or industry average, then compare. If a company trades at a noticeably lower multiple than similar businesses with similar growth and risk profiles, it may be undervalued (or the market may be pricing in a problem the investor hasn''t spotted). Relative valuation is faster and less assumption-heavy than DCF, but it only tells you how a company is priced relative to its peers, not whether the whole peer group is fairly priced.","example":"Three similar regional banks trade at price-to-earnings multiples of 11x, 12x, and 18x. If the 18x bank doesn''t have meaningfully better growth prospects or lower risk than the other two, an investor using relative valuation might flag it as expensive compared to its peer group, worth investigating further before buying, even without building a full DCF model."},{"heading":"Margin of Safety and the Limits of Valuation","explanation":"Because every valuation method rests on assumptions, future growth rates, discount rates, peer comparability, no valuation estimate should be treated as an exact, guaranteed number. Experienced investors build in a margin of safety: only buying when the market price is meaningfully below their estimated intrinsic value, leaving room for error in their assumptions. This doesn''t guarantee a good outcome, since the underlying estimate itself could be wrong, but it reduces the damage if reality falls short of projections. This is also why two skilled analysts can look at the same company and arrive at meaningfully different valuations, they''re making different assumptions about growth, risk, and the future.","example":"An investor estimates a stock''s intrinsic value at $50 per share but only buys if it trades at $35 or below, a roughly 30% margin of safety. If their growth assumptions turn out to be too optimistic and the real intrinsic value was closer to $40, they still bought below that lower figure and are less likely to suffer a large loss than someone who paid $48 expecting the full $50 estimate to be realized."}]'::jsonb, 'With the S&P 500 trading around the 5,800 level, the index as a whole carries a forward price-to-earnings multiple in the low-20s, above its long-run historical average closer to 16-18x. Picture an illustrative software company trading at 35 times forward earnings while a mature industrial peer trades at 14 times: the gap reflects the market''s expectation that the software company will grow earnings much faster in the years ahead. Whether that premium is justified depends entirely on whether the growth materializes, which is exactly the kind of judgment call valuation frameworks like DCF and relative multiples are built to help investors reason through, not a guarantee that either price is ''correct.''', ARRAY['Intrinsic value is an estimate of what a business is actually worth; market price is simply what it''s trading for right now','Discounted cash flow (DCF) values a company by projecting future cash flows and converting them into today''s dollars','Relative valuation compares a company''s multiples (like P/E) to similar peers rather than modeling cash flows from scratch','All valuation methods depend on assumptions about growth and risk, which is why estimates vary between analysts','A margin of safety, buying meaningfully below estimated intrinsic value, helps cushion against being wrong']::text[], ARRAY['Treating a valuation estimate as a precise, guaranteed ''fair price'' rather than an assumption-driven range','Using relative valuation without checking that the peer companies are actually comparable in growth and risk','Building a DCF model with overly optimistic growth assumptions that inflate the estimated value','Ignoring margin of safety and paying a price that leaves no room for being wrong','Confusing a low valuation multiple with automatic ''cheapness'' without asking why the market is pricing it that way']::text[], 'In your virtual $1,000 portfolio, choose a stock you hold and look up its P/E ratio and one or two of its closest industry peers on the Market tab. Note whether it trades at a premium or discount to those peers, and write down one reason that might justify the difference (such as faster growth or higher risk) rather than assuming the cheaper one is automatically the better buy.', 'Valuation is the process of estimating what a company is actually worth, distinct from whatever price it happens to trade at today. Whether using discounted cash flow analysis or relative multiples compared to peers, every valuation rests on assumptions about growth and risk, which is exactly why building in a margin of safety matters more than chasing a single ''correct'' number.', 50, 20
from lessons where slug = 'valuation';

with q_1 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 1, 'What is the best definition of ''intrinsic value'' in investing?', 'b', 'Intrinsic value is an analyst''s estimate of a company''s true underlying worth, derived from factors like cash flows, growth, and risk, rather than simply what the market currently charges for the stock.', 'Intrinsic value is a calculated estimate of true worth based on fundamentals; it is different from the market price, which can be pushed above or below intrinsic value by sentiment, hype, or fear.'
  from lessons where slug = 'valuation'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'The current trading price of a stock on the exchange' from q_1
union all select id, 'b', 'An estimate of what a company is actually worth based on its fundamentals, independent of its market price' from q_1
union all select id, 'c', 'The par value printed on a stock certificate' from q_1
union all select id, 'd', 'The average price a stock has traded at over the past year' from q_1;

with q_2 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 2, 'Why might a stock''s market price diverge from its intrinsic value?', 'b', 'Markets are influenced by emotion, speculation, and short-term news flow, which can cause prices to overshoot or undershoot a company''s fundamental worth, creating opportunities for value-focused investors.', 'Market price reflects what buyers and sellers are willing to transact at right now, which can be swayed by sentiment and short-term news, while intrinsic value is a more stable fundamental estimate — the two are not required to match at any given moment.'
  from lessons where slug = 'valuation'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'Market prices always equal intrinsic value in an efficient market' from q_2
union all select id, 'b', 'Investor sentiment, hype, fear, and short-term news can push prices away from fundamental value' from q_2
union all select id, 'c', 'Intrinsic value changes every time the stock trades' from q_2
union all select id, 'd', 'Regulators set the market price directly' from q_2;

with q_3 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 3, 'What is the core idea behind a discounted cash flow (DCF) valuation?', 'b', 'DCF analysis projects a company''s expected future free cash flows and discounts them back to present value, reflecting the time value of money and investment risk, to estimate what the business is worth today.', 'DCF is based on projecting future cash flows and discounting them to present value using a required rate of return; it does not rely on historical dividends, current-year revenue alone, or analyst price targets.'
  from lessons where slug = 'valuation'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'A stock is worth the sum of all its historical dividend payments' from q_3
union all select id, 'b', 'A company''s value equals its future cash flows converted to today''s dollars using a discount rate' from q_3
union all select id, 'c', 'A company''s value equals its total revenue for the current year' from q_3
union all select id, 'd', 'A stock''s value is set by averaging analyst price targets' from q_3;

with q_4 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 4, 'In a DCF model, why are future cash flows discounted rather than simply added up?', 'b', 'A dollar received years from now is worth less than a dollar today because of inflation, opportunity cost, and uncertainty, so DCF applies a discount rate to translate future cash flows into present-day value.', 'Discounting reflects the time value of money and the risk that projected cash flows may not materialize as expected; simply summing undiscounted future cash flows would overstate what those cash flows are worth in today''s terms.'
  from lessons where slug = 'valuation'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'Because taxes reduce all cash flows to zero over time' from q_4
union all select id, 'b', 'Because money received in the future is worth less than the same amount received today due to the time value of money and risk' from q_4
union all select id, 'c', 'Because accounting rules require all future numbers to be discounted by law' from q_4
union all select id, 'd', 'Because discounting eliminates the need to estimate growth rates' from q_4;

with q_5 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 5, 'What does ''relative valuation'' involve?', 'b', 'Relative valuation benchmarks a company against comparable peers using ratios like P/E, P/S, or EV/EBITDA to judge whether it looks cheap or expensive relative to similar businesses.', 'Relative valuation is a comparison-based approach that uses peer or industry multiples, in contrast to DCF, which is an intrinsic, standalone method based on a company''s own projected cash flows.'
  from lessons where slug = 'valuation'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'Estimating a company''s value purely from its own projected future cash flows' from q_5
union all select id, 'b', 'Comparing a company''s valuation metrics, such as P/E or EV/EBITDA, to similar companies or industry peers' from q_5
union all select id, 'c', 'Valuing a company based only on its book value' from q_5
union all select id, 'd', 'Ignoring all comparable companies and focusing solely on macroeconomic trends' from q_5;

with q_6 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 6, 'Which of the following is a common limitation of relative valuation methods?', 'b', 'Relative valuation only tells you how a stock compares to its peers, not whether the whole group is fairly priced, so a stock can appear attractive relative to overpriced peers while still being overvalued on an absolute basis.', 'The key weakness of relative valuation is that it depends on the peer group being reasonably priced; if the whole sector or market is in a bubble, relative comparisons can mislead investors into thinking an expensive stock is a bargain.'
  from lessons where slug = 'valuation'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'They require forecasting cash flows 10 years into the future' from q_6
union all select id, 'b', 'If the entire peer group or sector is overvalued, a stock can look ''cheap'' relative to peers while still being expensive in absolute terms' from q_6
union all select id, 'c', 'They cannot be used for public companies' from q_6
union all select id, 'd', 'They never use any market data' from q_6;

with q_7 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 7, 'What is the ''margin of safety'' concept in value investing?', 'b', 'Margin of safety means purchasing an asset well below your estimate of its true worth, so that even if your valuation is somewhat wrong or conditions change, the downside risk is limited.', 'Margin of safety is about the gap between price and estimated intrinsic value, not about timing purchases at highs, a specific diversification count, or dividend policy; it acts as a cushion against valuation mistakes and unforeseen events.'
  from lessons where slug = 'valuation'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'Buying a stock only after it has hit a new all-time high' from q_7
union all select id, 'b', 'Buying a security at a significant discount to its estimated intrinsic value to protect against errors in analysis or bad luck' from q_7
union all select id, 'c', 'Diversifying across exactly 20 different stocks' from q_7
union all select id, 'd', 'Only investing in companies that pay dividends' from q_7;

with q_8 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 8, 'Why do value investors consider margin of safety especially important?', 'b', 'Since intrinsic value is an estimate based on assumptions that can turn out wrong, buying at a meaningful discount provides a buffer that reduces the risk of permanent capital loss.', 'Margin of safety does not guarantee against price declines; it simply reduces risk by ensuring that even if assumptions in the valuation are somewhat off, the purchase price still leaves room for error.'
  from lessons where slug = 'valuation'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'Because it guarantees a stock will never decline in price' from q_8
union all select id, 'b', 'Because valuation estimates involve uncertainty, and a discount to intrinsic value helps cushion against forecasting errors' from q_8
union all select id, 'c', 'Because it eliminates the need for any fundamental analysis' from q_8
union all select id, 'd', 'Because regulators require a minimum safety margin on all trades' from q_8;

with q_9 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 9, 'An investor uses a DCF model and separately checks the stock''s P/E ratio against industry peers. What is the primary benefit of using both approaches together?', 'b', 'Using both intrinsic and relative valuation approaches helps investors sanity-check their estimates; if the two methods diverge sharply, it signals a need to dig deeper into assumptions or peer comparability.', 'DCF and relative valuation rely on different inputs and rarely produce identical results, but using both together helps catch flawed assumptions in either method, giving a more robust view of value than relying on a single approach.'
  from lessons where slug = 'valuation'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'It guarantees the two methods will produce identical values' from q_9
union all select id, 'b', 'Combining an intrinsic method (DCF) with a relative method (peer comps) provides cross-validation and can reveal when one approach may be misleading' from q_9
union all select id, 'c', 'It removes the need to know the company''s growth rate' from q_9
union all select id, 'd', 'It replaces the need to read the financial statements' from q_9;

with q_10 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 10, 'A company trades at a P/E far below its industry average, and a DCF model using conservative assumptions still suggests the stock is undervalued. Which investing principle most directly supports considering a purchase, assuming the discount is large enough?', 'b', 'When multiple valuation approaches, both relative (low P/E vs. peers) and intrinsic (conservative DCF), point to undervaluation, that convergence supports a margin of safety case for the stock being a reasonably priced opportunity.', 'The scenario describes a stock that looks cheap under both a relative measure and a conservative intrinsic estimate, which is the essence of margin of safety, buying below estimated worth, rather than momentum or market timing, which are unrelated to valuation discount.'
  from lessons where slug = 'valuation'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'Momentum investing, which favors stocks already rising in price' from q_10
union all select id, 'b', 'Margin of safety, since the stock appears to trade at a meaningful discount to estimated intrinsic value across multiple methods' from q_10
union all select id, 'c', 'Market timing based on economic forecasts' from q_10
union all select id, 'd', 'Buying solely because the P/E ratio is a round number' from q_10;

-- ===== pe-ratio =====
insert into lesson_content (lesson_id, learning_outcomes, concepts, market_insight, key_takeaways, common_mistakes, portfolio_challenge, lesson_summary, xp_reward, coins_reward)
select id, ARRAY['Calculate and explain what the price-to-earnings (P/E) ratio measures','Distinguish between trailing P/E and forward P/E','Interpret what a high P/E versus a low P/E typically signals about market expectations','Identify the key limitations of using P/E ratio in isolation','Use the PEG ratio to adjust P/E comparisons for differing growth rates']::text[], '[{"heading":"What the P/E Ratio Measures","explanation":"The price-to-earnings (P/E) ratio is calculated by dividing a company''s share price by its earnings per share (EPS). It tells you how many dollars investors are willing to pay today for each dollar of the company''s annual earnings. A P/E of 20 means investors are paying $20 for every $1 of current annual earnings, sometimes described as it would take 20 years of current earnings to ''pay back'' the purchase price if earnings stayed flat (a simplification, since earnings usually change over time). P/E is one of the most widely used valuation shortcuts because it''s easy to calculate and quickly comparable across companies, though as with any single metric it should never be used entirely on its own.","example":"A stock trades at $60 per share and earned $3.00 per share over the last year, giving it a P/E of 20 ($60 ÷ $3.00). A competitor trades at $40 per share with EPS of $4.00, giving it a P/E of only 10. All else equal, the market is willing to pay twice as much per dollar of earnings for the first company, likely reflecting higher growth expectations, lower perceived risk, or both."},{"heading":"Trailing P/E vs. Forward P/E","explanation":"Trailing P/E uses the company''s actual reported earnings over the past 12 months, so it''s based on real, known numbers but may not reflect where the business is headed. Forward P/E instead uses analysts'' estimated earnings for the next 12 months, making it more forward-looking but dependent on projections that could turn out to be wrong. When a company''s earnings are expected to grow quickly, its forward P/E will typically be lower than its trailing P/E, since the denominator (expected earnings) is larger. Investors often look at both figures together to see whether a stock''s premium is being driven by past performance, future expectations, or both.","example":"A company''s trailing P/E is 30 based on last year''s EPS of $2.00 at a $60 share price. Analysts expect EPS to grow to $3.00 next year, making its forward P/E only 20 ($60 ÷ $3.00). An investor relying solely on the trailing P/E might dismiss the stock as expensive, missing that its forward-looking valuation is considerably more reasonable if the growth estimate proves accurate."},{"heading":"Interpreting High vs. Low P/E","explanation":"A high P/E generally signals that the market expects strong future earnings growth, or perceives the company as lower risk, and is willing to pay a premium for that. A low P/E can mean a stock is undervalued relative to its earnings power, but it can also mean the market expects earnings to decline, sees elevated risk, or the company operates in a mature, slow-growth industry where lower multiples are simply normal. What counts as ''high'' or ''low'' also depends heavily on sector: technology and high-growth companies routinely trade at much higher P/E multiples than utilities or banks, so P/E is most meaningful when compared within the same industry rather than across unrelated ones.","example":"A fast-growing cloud software company trading at a P/E of 45 might be considered reasonably priced within its high-growth peer group, while a regulated electric utility trading at the same P/E of 45 (versus its typical peer range of 15-18) would likely be seen as unusually expensive, since utilities generally grow earnings slowly and predictably."},{"heading":"Limitations of the P/E Ratio","explanation":"P/E has real blind spots. It doesn''t work for companies with negative earnings (a negative P/E is meaningless), and it can be distorted by one-time accounting items, such as a large asset sale that temporarily inflates or deflates reported earnings. P/E also ignores a company''s debt load entirely, two companies with the same P/E can have very different levels of financial risk if one carries far more debt. And P/E says nothing on its own about growth, a high P/E stock growing earnings 30% a year can be a better value than a low P/E stock with no growth at all. To adjust for growth, investors sometimes use the PEG ratio (P/E divided by expected annual earnings growth rate), where a PEG near or below 1.0 is often considered reasonably priced relative to growth.","example":"A company with a P/E of 25 and expected annual earnings growth of 25% has a PEG ratio of 1.0 (25 ÷ 25), suggesting its price may be reasonably justified by its growth. A different company also trading at a P/E of 25 but with only 5% expected growth has a PEG of 5.0, suggesting it''s considerably more expensive relative to its actual growth prospects, even though the raw P/E numbers looked identical."}]'::jsonb, 'With the S&P 500 near 5,800, the index''s forward P/E sits in the low-20s, above its multi-decade historical average closer to 16-18x, a gap analysts often attribute to expectations for continued earnings growth from a handful of large technology companies. Picture an illustrative semiconductor company trading at a forward P/E of 32 while the broader chip sector averages around 22: some of that premium reflects the market pricing in above-average expected growth, but it also means the stock has less room for error if quarterly earnings disappoint, since richly valued stocks often fall harder on earnings misses than cheaply valued ones.', ARRAY['P/E ratio equals share price divided by earnings per share, showing how much investors pay per dollar of annual earnings','Trailing P/E uses past 12 months'' actual earnings; forward P/E uses analysts'' estimated future earnings','A high P/E often reflects growth or safety expectations; a low P/E can mean either a bargain or a genuine warning sign','P/E is most meaningful when compared within the same industry, since ''normal'' multiples vary widely by sector','P/E ignores debt levels and can be distorted by one-time earnings events, so it should never be used alone']::text[], ARRAY['Comparing P/E ratios across unrelated industries without adjusting for typical sector norms','Assuming a low P/E automatically means a stock is cheap, without checking why earnings expectations are muted','Ignoring growth rates entirely and not considering a PEG ratio when comparing companies with different growth profiles','Using only trailing P/E and missing how expected earnings growth changes the forward-looking picture','Treating P/E as the sole valuation tool while ignoring debt, cash flow, and other fundamentals']::text[], 'In your virtual $1,000 portfolio, look up the trailing and forward P/E ratios of a stock you hold on the Market tab, and compare them to the average P/E of one or two companies in the same industry. Write down whether your stock looks expensive, cheap, or roughly in line with peers, and consider whether its expected growth rate would justify any difference.', 'The P/E ratio is a quick way to gauge how much investors are paying for a dollar of a company''s earnings, but a single number in isolation can mislead. Comparing trailing and forward P/E within the right industry context, and pairing it with growth-adjusted tools like the PEG ratio, gives a far more reliable read than looking at P/E alone.', 50, 20
from lessons where slug = 'pe-ratio';

with q_1 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 1, 'What does the price-to-earnings (P/E) ratio measure?', 'b', 'The P/E ratio is calculated as share price divided by earnings per share, showing how much investors are willing to pay for each dollar of the company''s profit.', 'P/E relates price to earnings per share, not revenue (that would be a price-to-sales ratio), total market value (that''s market capitalization), or dividend payout (that''s the payout ratio).'
  from lessons where slug = 'pe-ratio'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'How much investors are paying for each dollar of a company''s revenue' from q_1
union all select id, 'b', 'How much investors are paying for each dollar of a company''s earnings' from q_1
union all select id, 'c', 'The total market value of a company' from q_1
union all select id, 'd', 'The percentage of profit paid out as dividends' from q_1;

with q_2 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 2, 'What is the key difference between trailing P/E and forward P/E?', 'a', 'Trailing P/E is based on actual, already-reported earnings over the last 12 months, while forward P/E uses estimated earnings for the upcoming period, often the next fiscal year.', 'The distinction is about which earnings figure is used: trailing P/E relies on historical, reported earnings, while forward P/E relies on analyst estimates of future earnings, which introduces forecasting uncertainty.'
  from lessons where slug = 'pe-ratio'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'Trailing P/E uses past 12 months'' actual earnings, while forward P/E uses analysts'' projected future earnings' from q_2
union all select id, 'b', 'Trailing P/E only applies to dividend-paying stocks' from q_2
union all select id, 'c', 'Forward P/E uses only cash flow instead of earnings' from q_2
union all select id, 'd', 'There is no meaningful difference between the two' from q_2;

with q_3 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 3, 'Why might forward P/E be considered less reliable than trailing P/E in some cases?', 'a', 'Because forward P/E depends on analyst projections that can be overly optimistic or pessimistic and may not pan out, it carries more uncertainty than trailing P/E, which is grounded in actual reported earnings.', 'The reliability gap comes from the fact that forward P/E uses forecasted earnings, which can be wrong, whereas trailing P/E is based on real, already-reported financial results, not from any general rule about which figure is higher or lower.'
  from lessons where slug = 'pe-ratio'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'Forward P/E is based on estimates that may turn out to be inaccurate, while trailing P/E reflects confirmed, reported results' from q_3
union all select id, 'b', 'Forward P/E cannot be calculated for any company' from q_3
union all select id, 'c', 'Trailing P/E ignores earnings entirely' from q_3
union all select id, 'd', 'Forward P/E is always lower than trailing P/E' from q_3;

with q_4 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 4, 'A company has a much higher P/E ratio than the average of its industry peers. What does this most commonly suggest?', 'b', 'A high P/E relative to peers often reflects the market pricing in stronger expected growth, but it can also signal overvaluation, so it needs to be interpreted alongside growth prospects and other fundamentals.', 'A high relative P/E is not proof of weak fundamentals or guaranteed underperformance; it typically reflects that investors expect above-average growth, though it could also mean the stock has become expensive relative to its actual prospects.'
  from lessons where slug = 'pe-ratio'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'The company definitely has weaker fundamentals than its peers' from q_4
union all select id, 'b', 'Investors are pricing in higher expected future growth (or the stock could simply be overvalued)' from q_4
union all select id, 'c', 'The company pays no taxes' from q_4
union all select id, 'd', 'The stock is guaranteed to underperform going forward' from q_4;

with q_5 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 5, 'A company has a much lower P/E ratio than its industry peers. Which of the following is a reasonable interpretation?', 'b', 'A low P/E can indicate an undervalued opportunity, but it can also be a warning sign that the market has legitimate concerns about the company''s growth, risk, or competitive position, so further research is needed.', 'A low P/E is not automatically a buy signal; it requires investigating whether the market is underpricing the stock or correctly pricing in real risks such as declining growth or industry headwinds.'
  from lessons where slug = 'pe-ratio'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'The stock is always a bargain and should be purchased immediately' from q_5
union all select id, 'b', 'It could be undervalued, or the low price could reflect genuine concerns like slowing growth, risk, or a struggling business' from q_5
union all select id, 'c', 'The company definitely has no earnings' from q_5
union all select id, 'd', 'P/E ratios cannot be low for any real company' from q_5;

with q_6 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 6, 'What does the PEG ratio add to a standard P/E ratio analysis?', 'b', 'PEG ratio is calculated as P/E divided by expected earnings growth rate, which helps investors judge whether a high P/E is justified by strong growth or is simply expensive.', 'PEG specifically incorporates the earnings growth rate into the valuation picture, dividing P/E by growth, so it helps distinguish ''expensive for a reason'' (high growth) from ''expensive without justification,'' unlike P/E alone.'
  from lessons where slug = 'pe-ratio'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'It ignores earnings growth entirely and focuses only on price' from q_6
union all select id, 'b', 'It adjusts the P/E ratio by the company''s expected earnings growth rate, helping compare valuations across companies with different growth profiles' from q_6
union all select id, 'c', 'It replaces earnings per share with dividend per share' from q_6
union all select id, 'd', 'It measures a company''s total debt relative to equity' from q_6;

with q_7 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 7, 'As a general rule of thumb, a PEG ratio around 1.0 is often interpreted as indicating what?', 'a', 'A PEG ratio near 1.0 is commonly used as a rough benchmark suggesting the stock''s P/E is roughly in line with its expected growth rate, a rule of thumb popularized by investors like Peter Lynch.', 'A PEG near 1.0 is a rough heuristic for fair valuation relative to growth expectations; it says nothing about earnings existing or not, tax treatment, or guaranteed price appreciation.'
  from lessons where slug = 'pe-ratio'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'The stock is fairly valued relative to its expected growth rate' from q_7
union all select id, 'b', 'The company has no earnings' from q_7
union all select id, 'c', 'The stock is certain to double in price' from q_7
union all select id, 'd', 'The company does not pay any taxes' from q_7;

with q_8 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 8, 'Why is it generally misleading to compare the P/E ratios of companies from very different industries?', 'b', 'A high-growth software company and a mature utility company have very different growth and risk characteristics, so their typical P/E ranges differ substantially, making cross-industry P/E comparisons less meaningful than comparisons within the same sector.', 'P/E norms vary a great deal by industry because of differing growth rates, capital intensity, and risk, which is why analysts typically compare a company''s P/E to peers in the same industry rather than across unrelated sectors.'
  from lessons where slug = 'pe-ratio'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'P/E ratios cannot be calculated outside of the technology sector' from q_8
union all select id, 'b', 'Different industries have different typical growth rates, capital needs, and risk profiles, so ''normal'' P/E levels vary widely by sector' from q_8
union all select id, 'c', 'All industries should have identical average P/E ratios' from q_8
union all select id, 'd', 'P/E ratios are only meaningful for companies with no debt' from q_8;

with q_9 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 9, 'A fast-growing tech company trades at a P/E of 45, while a slow-growing utility trades at a P/E of 15. Based on typical interpretation, what would be the most reasonable next step to judge whether the tech company''s P/E is justified?', 'b', 'Since the two companies have very different growth profiles, using a growth-adjusted measure like the PEG ratio, or comparing each P/E to its own industry and growth expectations, gives a much more meaningful comparison than the raw P/E figures.', 'A higher P/E is not automatically bad; growth companies typically command higher multiples. The better approach is to adjust for growth expectations (as with the PEG ratio) rather than judging valuation from the raw P/E number alone.'
  from lessons where slug = 'pe-ratio'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'Assume the tech company is overvalued simply because its P/E number is bigger' from q_9
union all select id, 'b', 'Compare each company''s P/E to its own expected earnings growth rate, for example by looking at the PEG ratio, rather than comparing the two P/E figures directly' from q_9
union all select id, 'c', 'Compare only their dividend yields' from q_9
union all select id, 'd', 'Ignore earnings entirely and compare stock prices directly' from q_9;

with q_10 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 10, 'A company just reported a one-time, unusually large gain from selling a subsidiary, which temporarily inflated its trailing 12-month earnings. What effect would this most likely have on its trailing P/E ratio, and why might forward P/E be more useful here?', 'a', 'A one-time gain inflates reported trailing earnings, which mechanically lowers the trailing P/E even though core, ongoing profitability hasn''t improved; forward P/E based on normalized future earnings estimates can better reflect the company''s true operating valuation.', 'One-time gains are included in reported earnings unless specifically excluded, so they can distort trailing P/E by making the company look cheaper than its ongoing business performance would justify, which is why forward P/E based on projected, more normalized earnings can be a useful cross-check.'
  from lessons where slug = 'pe-ratio'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'Trailing P/E would appear artificially low because of inflated recent earnings, and forward P/E, based on projected normalized earnings, may give a clearer picture of ongoing valuation' from q_10
union all select id, 'b', 'Trailing P/E would be unaffected since one-time gains are automatically excluded' from q_10
union all select id, 'c', 'Both trailing and forward P/E would be identical in this situation' from q_10
union all select id, 'd', 'The event would only affect the company''s market capitalization, not its P/E ratio' from q_10;

-- ===== market-capitalization =====
insert into lesson_content (lesson_id, learning_outcomes, concepts, market_insight, key_takeaways, common_mistakes, portfolio_challenge, lesson_summary, xp_reward, coins_reward)
select id, ARRAY['Calculate market capitalization as share price multiplied by shares outstanding','Classify companies as large-cap, mid-cap, or small-cap based on typical market cap ranges','Explain the general risk and growth tradeoffs across large-, mid-, and small-cap stocks','Distinguish market capitalization from enterprise value and understand what market cap does not capture','Explain why market cap changes with share price alone, not necessarily with business fundamentals']::text[], '[{"heading":"What Market Capitalization Measures","explanation":"Market capitalization (''market cap'') is the total value the stock market currently places on a company''s equity, calculated simply as current share price multiplied by total shares outstanding. It represents what it would theoretically cost to buy every outstanding share of the company at today''s price. Market cap is one of the most common ways to gauge a company''s size, often more informative than revenue alone, since it reflects what investors collectively believe the whole business is worth right now, including expectations about its future.","example":"A company has 500 million shares outstanding, and its stock trades at $40 per share. Its market capitalization is $20 billion (500 million x $40). If the share price rises to $50 with no change in shares outstanding, market cap grows to $25 billion, even though nothing about the underlying business has necessarily changed yet, only what the market is willing to pay for it."},{"heading":"Large-Cap Stocks","explanation":"Large-cap stocks are generally companies with market capitalizations above roughly $10 billion (with ''mega-cap'' sometimes used for the very largest, often above $200 billion). These tend to be established, well-known businesses with long track records, diversified revenue streams, and often steady (if slower) earnings growth. Because they are widely followed by analysts and heavily traded, large-caps tend to be less volatile day-to-day than smaller companies, though they are by no means risk-free, and their sheer size can make rapid growth harder to sustain.","example":"A large-cap consumer goods company with a $150 billion market cap might grow revenue at a steady 4-6% per year, supported by a well-established global brand and consistent cash flow, appealing to investors who prioritize stability over explosive growth."},{"heading":"Mid-Cap and Small-Cap Stocks","explanation":"Mid-cap stocks generally fall between roughly $2 billion and $10 billion in market cap, while small-cap stocks fall roughly between $300 million and $2 billion (exact thresholds vary by source). These companies are often earlier in their growth trajectory, potentially expanding revenue faster than large, mature businesses, but they typically come with higher volatility, less analyst coverage, thinner trading volume, and greater sensitivity to economic downturns since they often have less diversified operations or weaker balance sheets than large-caps.","example":"A small-cap biotech company with a $600 million market cap might see its stock swing 15-20% in a single day on news about a clinical trial result, reflecting both the higher growth potential and higher risk that comes with smaller, less-established companies compared to a diversified large-cap peer."},{"heading":"What Market Cap Doesn''t Capture","explanation":"Market cap measures the value of a company''s equity only, it says nothing about debt or cash on the balance sheet. Two companies with identical market caps can have very different total risk profiles if one carries significant debt and the other has none. This is why analysts often use enterprise value (market cap plus debt, minus cash) for a fuller picture of what it would actually cost to acquire and control a company outright. It''s also worth remembering that corporate actions like stock splits don''t change market cap at all, splitting each share into two only halves the price while doubling the share count, leaving total market cap unchanged.","example":"Company A and Company B both have a $10 billion market cap. Company A has $8 billion in debt and $1 billion in cash, giving it an enterprise value of $17 billion. Company B has no debt and $3 billion in cash, giving it an enterprise value of only $7 billion. Despite identical market caps, Company B is a meaningfully smaller and less financially risky business once debt and cash are factored in."}]'::jsonb, 'With the S&P 500 near 5,800, the index is market-cap weighted, meaning the largest companies by market capitalization influence its movement far more than smaller constituents; a handful of mega-cap technology companies, each with market caps well above $1 trillion, can move the entire index meaningfully even when hundreds of smaller companies in the index are flat or down. Picture an illustrative small-cap index trading well below its prior highs while large-cap benchmarks sit near records, a pattern sometimes seen when investors favor the perceived stability of bigger, more established companies during uncertain economic periods, illustrating how cap-size performance can diverge even within the same overall market.', ARRAY['Market cap equals share price multiplied by shares outstanding, representing the market''s current valuation of a company''s equity','Large-cap companies tend to be more established and stable, generally with slower but steadier growth','Mid- and small-cap companies often carry higher growth potential alongside meaningfully higher volatility and risk','Market cap doesn''t account for debt or cash; enterprise value gives a fuller picture of a company''s total worth','Market cap changes purely with share price movements, and corporate actions like stock splits don''t change it at all']::text[], ARRAY['Assuming a bigger market cap automatically means a safer investment in every case','Confusing market cap with enterprise value and ignoring a company''s debt load','Avoiding small- and mid-cap stocks entirely without recognizing the diversification and growth benefits they can offer','Thinking a stock split makes a company ''bigger'' or ''more valuable'' when market cap is actually unchanged','Comparing companies purely by share price rather than by market capitalization, which can be misleading since share price alone says nothing about company size']::text[], 'In your virtual $1,000 portfolio, check the market capitalization of each stock you hold on the Market tab and classify them as large-, mid-, or small-cap. Note whether your virtual portfolio is concentrated in one size category, and consider what adding a stock from an underrepresented category might do to your overall risk and growth balance.', 'Market capitalization is a simple but powerful way to gauge company size and understand the general risk and growth tradeoffs that come with large-, mid-, and small-cap stocks. Because it only reflects equity value, and can shift purely due to price movement, it works best alongside other measures like enterprise value and fundamentals rather than as a standalone judgment of a company''s worth.', 50, 20
from lessons where slug = 'market-capitalization';

with q_1 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 1, 'How is a company''s market capitalization calculated?', 'b', 'Market capitalization is calculated by multiplying a company''s current stock price by its total number of shares outstanding, representing the total market value of its equity.', 'Market cap is a market-value measure of equity, share price times shares outstanding, not a balance sheet calculation like assets minus liabilities (that''s closer to book value) or a function of revenue and margins.'
  from lessons where slug = 'market-capitalization'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'Total assets minus total liabilities' from q_1
union all select id, 'b', 'Current share price multiplied by the total number of outstanding shares' from q_1
union all select id, 'c', 'Annual revenue multiplied by the profit margin' from q_1
union all select id, 'd', 'Total debt plus cash on the balance sheet' from q_1;

with q_2 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 2, 'Which category generally describes large-cap companies?', 'a', 'Large-cap companies are generally defined as having a market capitalization above roughly $10 billion, and they tend to be mature, well-established businesses with a long track record.', 'Market cap categories (large, mid, small) are based purely on total market value of equity, not employee count, P/E ratio, or private vs. public status.'
  from lessons where slug = 'market-capitalization'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'Companies with a market capitalization typically above $10 billion, often established, well-known businesses' from q_2
union all select id, 'b', 'Companies with fewer than 10 employees' from q_2
union all select id, 'c', 'Companies that have never issued public stock' from q_2
union all select id, 'd', 'Companies with the highest P/E ratio in the market' from q_2;

with q_3 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 3, 'Small-cap stocks are generally associated with which of the following characteristics?', 'b', 'Small-cap companies often have more room to grow rapidly, but they also tend to be less established, less liquid, and more volatile, carrying higher risk than large-cap stocks.', 'Small caps are typically more volatile and riskier than large caps, not less; they can offer higher growth potential, but that comes with more risk, not a guarantee of outperformance.'
  from lessons where slug = 'market-capitalization'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'Lower volatility and slower growth potential than large caps' from q_3
union all select id, 'b', 'Higher potential growth but typically greater volatility and risk than large-cap stocks' from q_3
union all select id, 'c', 'Guaranteed higher returns than large-cap stocks every year' from q_3
union all select id, 'd', 'No exposure to market risk' from q_3;

with q_4 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 4, 'Where do mid-cap companies typically fall in terms of risk and growth profile relative to large-cap and small-cap stocks?', 'b', 'Mid-cap companies are often past the high-risk startup phase but still have meaningful growth potential, positioning them between the stability of large caps and the higher risk/reward profile of small caps.', 'Mid-cap is a market-value tier, not a sector-specific or risk-extreme category; mid-caps typically represent a middle ground in both size and risk/growth characteristics between large-cap and small-cap companies.'
  from lessons where slug = 'market-capitalization'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'Mid-caps are always riskier than small-caps' from q_4
union all select id, 'b', 'Mid-caps generally sit between large-caps and small-caps, offering a balance of growth potential and relative stability' from q_4
union all select id, 'c', 'Mid-caps have no market capitalization' from q_4
union all select id, 'd', 'Mid-caps are only found in the technology sector' from q_4;

with q_5 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 5, 'What does enterprise value (EV) represent that market capitalization alone does not?', 'b', 'Enterprise value equals market capitalization plus total debt minus cash and cash equivalents, capturing the full theoretical takeover cost of a business, including the debt an acquirer would assume and the cash they would gain.', 'Enterprise value adjusts market cap for debt and cash: it adds debt (since an acquirer would need to cover it) and subtracts cash (since that cash offsets the purchase cost), giving a more complete valuation than market cap alone.'
  from lessons where slug = 'market-capitalization'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'EV is simply market cap divided by two' from q_5
union all select id, 'b', 'EV incorporates a company''s total debt and subtracts cash, reflecting the true cost to acquire the entire business' from q_5
union all select id, 'c', 'EV only measures shareholder equity, ignoring debt' from q_5
union all select id, 'd', 'EV is identical to market capitalization in every case' from q_5;

with q_6 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 6, 'Why might enterprise value be a more useful metric than market capitalization when comparing companies with very different debt levels?', 'b', 'Two companies with the same market cap could have very different total obligations if one carries significant debt; EV captures that difference by including debt, giving a fuller picture of overall company value for comparison purposes.', 'Market cap reflects only the equity portion of a company''s value and does not include debt, so comparing companies purely on market cap can be misleading when debt loads differ significantly; EV corrects for this by folding in debt and cash.'
  from lessons where slug = 'market-capitalization'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'Because market cap already accounts for all debt automatically' from q_6
union all select id, 'b', 'Because EV reflects the total cost of acquiring a business including its debt obligations, while market cap only reflects the value of equity' from q_6
union all select id, 'c', 'Because enterprise value ignores share price entirely' from q_6
union all select id, 'd', 'Because debt has no impact on company valuation' from q_6;

with q_7 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 7, 'Two companies have identical market capitalizations of $50 billion. Company X has $20 billion in debt and $2 billion in cash, while Company Y has no debt and $10 billion in cash. Which company has the higher enterprise value?', 'a', 'Company X''s EV = $50B + $20B debt − $2B cash = $68B, while Company Y''s EV = $50B + $0 debt − $10B cash = $40B. Despite equal market caps, Company X has a much higher enterprise value because of its heavier debt load.', 'Enterprise value adds debt and subtracts cash from market cap. Company X''s larger debt and smaller cash cushion push its EV well above Company Y''s, showing that identical market caps can hide very different underlying enterprise values.'
  from lessons where slug = 'market-capitalization'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'Company X, because its enterprise value is higher due to its larger debt load relative to cash' from q_7
union all select id, 'b', 'Company Y, because it has more cash' from q_7
union all select id, 'c', 'They have identical enterprise values since market cap is the same' from q_7
union all select id, 'd', 'Enterprise value cannot be determined from this information' from q_7;

with q_8 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 8, 'Which market cap tier would a company with a market value of approximately $500 million typically be classified as?', 'c', 'A market value around $500 million typically falls within the small-cap range, which generally spans from roughly $300 million to $2 billion, though exact thresholds vary by source.', 'Market cap tiers scale from micro/small to mid to large/mega; a company valued around $500 million sits in the small-cap range, well below the multi-billion-dollar thresholds typically used for mid-cap and large-cap classification.'
  from lessons where slug = 'market-capitalization'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'Mega-cap' from q_8
union all select id, 'b', 'Large-cap' from q_8
union all select id, 'c', 'Small-cap' from q_8
union all select id, 'd', 'Mid-cap' from q_8;

with q_9 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 9, 'An investor building a diversified portfolio chooses to include large-cap, mid-cap, and small-cap stocks. What is the primary rationale behind this approach?', 'b', 'Diversifying across market cap tiers lets an investor blend the relative stability and established track records of large-caps with the higher growth potential, and higher risk, of small- and mid-cap companies, aiming for a more balanced risk/return profile.', 'No diversification strategy eliminates risk entirely or guarantees returns; mixing market cap tiers is instead about balancing the trade-off between the stability of larger, established companies and the growth potential and volatility of smaller ones.'
  from lessons where slug = 'market-capitalization'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'To eliminate all investment risk entirely' from q_9
union all select id, 'b', 'To balance the relative stability of larger companies with the higher growth potential (and higher risk) of smaller companies' from q_9
union all select id, 'c', 'Because market cap size guarantees a certain rate of return' from q_9
union all select id, 'd', 'Because small-cap and large-cap stocks always move in the same direction' from q_9;

with q_10 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 10, 'A company has a market capitalization of $30 billion but total debt of $45 billion and only $1 billion in cash. What does this scenario suggest an investor should consider before evaluating the company using market cap alone?', 'a', 'This company''s enterprise value would be $30B + $45B − $1B = $74B, far higher than its $30B market cap, revealing a heavy debt burden that market cap alone does not capture, which is important context for assessing risk.', 'Market capitalization reflects only the equity value and says nothing directly about debt; a company can have substantial debt relative to its market cap, which is exactly why enterprise value, which folds in debt and cash, gives a more complete risk picture.'
  from lessons where slug = 'market-capitalization'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'Market cap alone may understate the company''s true enterprise value and financial risk, since its enterprise value would be substantially higher due to the large net debt' from q_10
union all select id, 'b', 'The company has no financial risk since debt does not affect market capitalization' from q_10
union all select id, 'c', 'Market capitalization already fully accounts for the company''s debt burden' from q_10
union all select id, 'd', 'This scenario is impossible since market cap must always exceed total debt' from q_10;

-- ===== dividend-investing =====
insert into lesson_content (lesson_id, learning_outcomes, concepts, market_insight, key_takeaways, common_mistakes, portfolio_challenge, lesson_summary, xp_reward, coins_reward)
select id, ARRAY['Explain what dividends are and how companies decide to pay them','Calculate dividend yield and explain what it represents','Calculate and interpret the payout ratio as a measure of dividend sustainability','Describe the core logic behind dividend growth investing','Identify the risks of chasing high dividend yields, including potential dividend cuts']::text[], '[{"heading":"What Are Dividends","explanation":"A dividend is a portion of a company''s profit distributed directly to shareholders, typically in cash, on a regular schedule (often quarterly). A company''s board of directors decides whether to pay a dividend, how much, and when, based on profitability, cash flow, and future capital needs. Not all companies pay dividends; many growth-oriented companies choose to reinvest all profits back into the business instead, believing that reinvestment will generate better returns than distributing cash to shareholders. Dividends are one way companies return value to shareholders, alongside share buybacks, and receiving them doesn''t require selling any shares.","example":"A company declares a quarterly dividend of $0.50 per share. An investor holding 100 shares receives $50 in cash roughly every three months, or $200 per year, simply for holding the stock, separate from any gain or loss in the share price itself."},{"heading":"Dividend Yield","explanation":"Dividend yield expresses a company''s annual dividend payment as a percentage of its current share price, calculated as annual dividend per share divided by share price. It tells investors what cash return they''re earning from dividends alone, relative to what they''d pay for the stock today, similar in spirit to the interest rate on a savings account. Because yield depends on share price, it moves even when the actual dividend payment doesn''t change, a falling stock price mechanically raises the yield, while a rising stock price lowers it (assuming the dividend amount stays constant).","example":"A stock pays $2.00 per share annually in dividends and trades at $50 per share, giving it a dividend yield of 4% ($2.00 ÷ $50). If the stock price later falls to $40 with no change in the dividend, the yield rises to 5% ($2.00 ÷ $40), a higher yield that reflects a falling price rather than an improving business."},{"heading":"Payout Ratio","explanation":"The payout ratio measures what percentage of a company''s earnings is being paid out as dividends, calculated as total dividends paid divided by net income (or dividend per share divided by EPS). A lower payout ratio suggests a company retains more earnings to reinvest and has more cushion to keep paying (or grow) its dividend even if earnings dip temporarily. A very high payout ratio, especially one above 100%, can signal that a company is paying out more than it''s earning, a warning sign that the dividend may not be sustainable if profits don''t improve.","example":"A company earns $4.00 per share and pays $1.00 per share in annual dividends, a 25% payout ratio, leaving plenty of room to maintain the dividend even in a weaker year. A different company earning only $1.10 per share but paying $1.00 in dividends has a payout ratio of roughly 91%, leaving very little buffer, a scenario that often precedes a dividend cut if earnings decline further."},{"heading":"Dividend Growth Investing","explanation":"Rather than chasing the single highest current yield, dividend growth investors focus on companies with a track record of consistently increasing their dividend payments year after year, often signaling durable, growing profitability and shareholder-friendly management. Some companies, sometimes called ''Dividend Aristocrats,'' have raised their dividend annually for 25 consecutive years or more. The logic is that a modest current yield with steady annual increases can compound into a much larger effective yield on the original purchase price over time, while also reflecting an underlying business healthy enough to keep growing its payout.","example":"An investor buys a stock yielding 2% today, but the company has raised its dividend by roughly 8% every year for the past decade. If that growth continues, the yield on the investor''s original purchase price (not the current price) could roughly double within about nine years, even without any change in share price, purely from the dividend growing over time."}]'::jsonb, 'With the S&P 500 around 5,800, the index''s average dividend yield sits near 1.3%, historically low by past standards, largely because many of today''s largest constituent companies reinvest heavily in growth rather than paying large dividends. Picture an illustrative regulated utility stock yielding around 4% alongside a payout ratio near 65%, a combination that looks sustainable, contrasted with another illustrative company yielding an eye-catching 9% but with a payout ratio above 120%, a red flag often described as a ''yield trap,'' where the high yield reflects market skepticism that the dividend can be maintained rather than a genuine bargain.', ARRAY['Dividends are a portion of company profit paid directly to shareholders, decided at the board''s discretion','Dividend yield equals annual dividend per share divided by share price, and rises when share price falls, even with no change in the payment','Payout ratio shows what percentage of earnings is being distributed as dividends; a very high payout ratio can signal an unsustainable dividend','Dividend growth investing favors companies with a track record of steadily raising payouts over chasing the highest current yield','An unusually high dividend yield can be a warning sign (a ''yield trap'') rather than a bargain, especially paired with a high payout ratio']::text[], ARRAY['Chasing the highest dividend yield without checking the payout ratio or the reason the yield is elevated','Assuming a falling stock price with a rising yield is automatically a buying opportunity','Ignoring dividend growth history and focusing only on the current yield number','Forgetting that dividends are not guaranteed and can be cut or suspended if earnings deteriorate','Overlooking total return by focusing solely on dividend income and ignoring potential share price appreciation or decline']::text[], 'In your virtual $1,000 portfolio, find a dividend-paying stock you hold or are watching on the Market tab, and calculate its dividend yield and payout ratio using its current price, dividend per share, and EPS. Decide whether the payout ratio suggests the dividend looks sustainable, and note what you''d want to see before trusting a stock with an unusually high yield.', 'Dividends offer a way to earn cash returns from stock ownership without selling shares, but yield alone doesn''t tell the whole story. Checking the payout ratio for sustainability and favoring companies with a history of steady dividend growth helps separate durable income opportunities from yield traps that may not hold up.', 50, 20
from lessons where slug = 'dividend-investing';

with q_1 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 1, 'How is dividend yield calculated?', 'a', 'Dividend yield is calculated by dividing the annual dividend paid per share by the current stock price, expressed as a percentage, showing the cash return an investor receives relative to the price paid.', 'Dividend yield relates the dividend to the stock''s price, not to net income (that ratio is closer to the payout ratio) or to a P/E-style calculation involving earnings per share.'
  from lessons where slug = 'dividend-investing'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'Annual dividend per share divided by the current share price' from q_1
union all select id, 'b', 'Total dividends paid divided by net income' from q_1
union all select id, 'c', 'Share price divided by earnings per share' from q_1
union all select id, 'd', 'Market capitalization divided by total dividends paid' from q_1;

with q_2 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 2, 'What does the dividend payout ratio measure?', 'a', 'The payout ratio is calculated as total dividends paid divided by net income, showing what portion of earnings a company distributes to shareholders versus retains for reinvestment.', 'Payout ratio specifically measures the share of net income distributed as dividends; it does not relate to stock price changes, share count, or the debt-to-equity relationship.'
  from lessons where slug = 'dividend-investing'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'The percentage of a company''s net income that is paid out to shareholders as dividends' from q_2
union all select id, 'b', 'The percentage change in a stock''s price over the past year' from q_2
union all select id, 'c', 'The total number of shares outstanding' from q_2
union all select id, 'd', 'The ratio of a company''s debt to its equity' from q_2;

with q_3 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 3, 'Why might an unusually high dividend yield sometimes be a warning sign rather than a bargain?', 'b', 'Since yield is dividend divided by price, a sharp stock price decline (often due to deteriorating fundamentals) can mechanically inflate the yield, even though the underlying dividend may soon be reduced or eliminated.', 'An elevated yield isn''t automatically good news; because yield rises as price falls, a very high yield can reflect market concern about the company''s ability to sustain its dividend, so investors should investigate the underlying business health rather than chase yield alone.'
  from lessons where slug = 'dividend-investing'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'High yields are always a sign of strong, sustainable financial health' from q_3
union all select id, 'b', 'A high yield can result from a falling stock price due to business troubles, which may signal an unsustainable dividend at risk of being cut' from q_3
union all select id, 'c', 'Dividend yield has no relationship to stock price' from q_3
union all select id, 'd', 'High yields are illegal under securities law' from q_3;

with q_4 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 4, 'A company has a payout ratio of over 100%, meaning it is paying out more in dividends than it earns in net income. What risk does this typically signal?', 'b', 'A payout ratio above 100% means the company is paying out more than its current earnings can support, which is often unsustainable over the long run unless earnings recover or the company draws down cash reserves or takes on debt.', 'Payout ratios consistently above 100% raise sustainability concerns, since the company is distributing more than it earns; this situation has no direct bearing on the company''s debt level or future stock price, but it is generally a cautionary signal about dividend durability.'
  from lessons where slug = 'dividend-investing'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'No risk, since payout ratios above 100% are common and sustainable indefinitely' from q_4
union all select id, 'b', 'The dividend may not be sustainable long-term unless earnings improve, since the company is distributing more than it currently earns' from q_4
union all select id, 'c', 'The company has zero debt' from q_4
union all select id, 'd', 'The company''s stock price will automatically double' from q_4;

with q_5 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 5, 'What is the central idea behind ''dividend growth investing''?', 'b', 'Dividend growth investing emphasizes companies that reliably raise their dividends year after year, which often reflects durable business strength and can compound income over time, rather than chasing the highest current yield.', 'Dividend growth investing prioritizes a track record of rising payouts over time rather than simply the highest yield today; chasing the highest yield alone can lead investors into companies with unsustainable or shrinking dividends.'
  from lessons where slug = 'dividend-investing'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'Focusing only on stocks with the single highest current dividend yield available' from q_5
union all select id, 'b', 'Investing in companies with a strong history of consistently increasing their dividend payments over time' from q_5
union all select id, 'c', 'Buying only companies that have never paid a dividend' from q_5
union all select id, 'd', 'Selling a stock immediately after it pays its first dividend' from q_5;

with q_6 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 6, 'Why do dividend growth investors often value a strong dividend growth track record over the current dividend yield?', 'a', 'A consistent history of dividend increases often reflects a management team confident in stable or growing earnings, and reinvested growing dividends can meaningfully compound an investor''s total return over long holding periods.', 'The appeal of dividend growth lies in what it signals about business quality and the compounding effect on income over time; it does not guarantee price stability and should still be paired with broader analysis of the company''s fundamentals.'
  from lessons where slug = 'dividend-investing'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'Because a rising dividend can signal consistent earnings growth and financial discipline, and can compound an investor''s income and total return over time' from q_6
union all select id, 'b', 'Because dividend growth guarantees the stock price will never fall' from q_6
union all select id, 'c', 'Because a rising dividend eliminates the need to evaluate the underlying business' from q_6
union all select id, 'd', 'Because dividend growth is unrelated to a company''s profitability' from q_6;

with q_7 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 7, 'A mature company retains a relatively low percentage of its earnings and pays out most of the rest as dividends. What does this suggest about how the company is likely allocating capital?', 'a', 'A high payout ratio typically indicates that a mature company, often with fewer high-return internal growth opportunities, chooses to return a larger share of profits to shareholders rather than reinvest heavily in the business.', 'A high dividend payout ratio reflects a capital allocation choice, favoring shareholder distributions over reinvestment, and is common among mature, stable companies; it is not evidence of financial distress or a legal requirement.'
  from lessons where slug = 'dividend-investing'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'It is prioritizing returning cash to shareholders over reinvesting heavily in growth opportunities' from q_7
union all select id, 'b', 'It has no earnings at all' from q_7
union all select id, 'c', 'It is required by law to pay out all earnings' from q_7
union all select id, 'd', 'It is planning to declare bankruptcy' from q_7;

with q_8 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 8, 'Two companies have the same dividend yield of 4%. Company A has a payout ratio of 40%, and Company B has a payout ratio of 95%. Which company''s dividend is generally considered more secure, all else being equal?', 'b', 'Company A retains a larger share of earnings, giving it more flexibility to maintain its dividend even during a temporary earnings decline, whereas Company B''s high payout ratio leaves little room for error if earnings weaken.', 'A lower payout ratio generally provides a larger buffer for sustaining dividends through earnings volatility; a very high payout ratio, even with an identical yield, leaves less margin for error and can be more vulnerable to a dividend cut.'
  from lessons where slug = 'dividend-investing'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'Company B, because a higher payout ratio always signals more confidence from management' from q_8
union all select id, 'b', 'Company A, because its lower payout ratio leaves more earnings cushion to sustain and grow the dividend even if profits dip' from q_8
union all select id, 'c', 'They are equally secure since the yields are identical' from q_8
union all select id, 'd', 'Company B, because paying out nearly all earnings reduces business risk' from q_8;

with q_9 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 9, 'An investor is deciding between a stock yielding 6% with a flat dividend history and a stock yielding 2% with 10 consecutive years of dividend increases. Which factor is most relevant to a dividend growth investing approach?', 'b', 'Dividend growth investing prioritizes the trajectory of dividend payments over time; a lower-yielding stock with a strong growth track record may compound income faster and reflect steadier business fundamentals than a higher-yielding stock with no growth history.', 'A high current yield with a flat or stagnant history doesn''t necessarily reflect a stronger business, and can sometimes signal limited growth or elevated risk; dividend growth investors look beyond the current yield to the consistency and trajectory of dividend increases.'
  from lessons where slug = 'dividend-investing'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'Only the current yield matters, so the 6% yielding stock is automatically the better choice' from q_9
union all select id, 'b', 'The consistent history of dividend increases in the 2% yielding stock may indicate a more attractive long-term compounding opportunity, even with a lower starting yield' from q_9
union all select id, 'c', 'Dividend history has no bearing on future dividend sustainability' from q_9
union all select id, 'd', 'The 6% yield stock must have the strongest underlying business' from q_9;

with q_10 as (
  insert into quiz_questions (lesson_id, order_index, prompt, correct_option_key, correct_explanation, incorrect_explanation)
  select id, 10, 'A company slashes its dividend by 50% after several years of paying out well over 100% of its earnings. What lesson does this scenario best illustrate for income-focused investors?', 'b', 'This scenario shows why monitoring the payout ratio matters: sustained payouts above 100% of earnings signal that a company is distributing more cash than it generates, which is often unsustainable and can foreshadow a future dividend cut.', 'Dividend cuts are often foreshadowed by unsustainable payout ratios; a payout ratio persistently above 100% is a red flag worth monitoring, since dividends are not guaranteed and companies can and do reduce them when payouts outstrip earnings for too long.'
  from lessons where slug = 'dividend-investing'
  returning id
)
insert into quiz_options (question_id, option_key, label)
select id, 'a', 'Dividend cuts are random events unrelated to a company''s payout ratio or earnings trends' from q_10
union all select id, 'b', 'A payout ratio consistently above 100% can be an early warning sign that a dividend is unsustainable and at risk of being reduced' from q_10
union all select id, 'c', 'High dividend yields are always safe regardless of payout ratio' from q_10
union all select id, 'd', 'Dividend payments are legally guaranteed once initiated' from q_10;

-- Mark all 30 core lessons as authored
update lessons set status = 'authored' where slug in (
  'what-is-investing',
  'stocks',
  'etfs',
  'mutual-funds',
  'risk-vs-return',
  'compound-interest',
  'diversification',
  'market-orders',
  'bull-vs-bear-markets',
  'reading-stock-charts',
  'sector-rotation',
  'economic-indicators',
  'inflation',
  'interest-rates',
  'portfolio-allocation',
  'fundamental-analysis',
  'technical-analysis',
  'behavioral-finance',
  'options-basics',
  'taxes',
  'dollar-cost-averaging',
  'value-investing',
  'growth-investing',
  'portfolio-rebalancing',
  'long-term-wealth-building',
  'financial-statements',
  'valuation',
  'pe-ratio',
  'market-capitalization',
  'dividend-investing'
);
