-- Create Review Tests

-- Duplicate review: should be rejected.
SELECT public.create_review(2, 1, 4, 'Another review.');

-- Invalid rating: should be rejected.
SELECT public.create_review(2, 1, 6, 'Good bottle.');

-- Blank review text: should be rejected.
SELECT public.create_review(2, 1, 5, '   ');

-- Member 1 has no purchases in the seeded data.
-- Expected: completed-purchase error.
SELECT public.create_review(1, 1, 5, 'Test review.');