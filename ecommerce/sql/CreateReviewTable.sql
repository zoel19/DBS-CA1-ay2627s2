CREATE TABLE public.review (
    id SERIAL PRIMARY KEY,

    member_id INTEGER NOT NULL
        REFERENCES public.member(id),

    product_id INTEGER NOT NULL
        REFERENCES public.product(id),

    rating SMALLINT NOT NULL
        CHECK (rating BETWEEN 1 AND 5),

    review_text TEXT NOT NULL
        CHECK (LENGTH(BTRIM(review_text)) > 0),

    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT uq_review_member_product
        UNIQUE (member_id, product_id)
);