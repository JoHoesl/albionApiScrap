CREATE TYPE albiondata.hist_price_per_city AS (
    price integer,
    city VARCHAR(256),
    date timestamp
);

CREATE TABLE albiondata.items (id SERIAL PRIMARY KEY,
                    item_name VARCHAR(256),
                    quality integer,
                    price albiondata.hist_price_per_city[]
                                         );
CREATE TABLE albiondata.recentitemschange (id SERIAL PRIMARY KEY,
                                            item_name VARCHAR(256),
                                            quality integer,
                                            price integer,
                                            city VARCHAR
                                            )