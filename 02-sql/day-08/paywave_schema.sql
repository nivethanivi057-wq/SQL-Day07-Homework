
CREATE DATABASE IF NOT EXISTS paywave;
USE paywave;

-- 1. Merchants table
CREATE TABLE merchants (
    merchant_id VARCHAR(6) NOT NULL,
    merchant_name VARCHAR(80) DEFAULT NULL,
    category VARCHAR(30) DEFAULT NULL,
    city VARCHAR(40) DEFAULT NULL,
    onboarded_on DATE DEFAULT NULL,
    mdr_pct DECIMAL(4,2) DEFAULT NULL,
    PRIMARY KEY (merchant_id),
    CHECK (mdr_pct >= 0)
);

-- 2. Campaigns table
CREATE TABLE campaigns (
    campaign_id VARCHAR(6) NOT NULL,
    campaign_name VARCHAR(60) DEFAULT NULL,
    start_date DATE DEFAULT NULL,
    end_date DATE DEFAULT NULL,
    cashback_pct DECIMAL(5,2) DEFAULT NULL,
    max_cashback DECIMAL(10,2) DEFAULT NULL,
    audience VARCHAR(20) DEFAULT NULL,
    PRIMARY KEY (campaign_id),
    CHECK (end_date >= start_date),
    CHECK (cashback_pct >= 0 AND cashback_pct <= 100)
);

-- 3. Users table
CREATE TABLE users (
    user_id VARCHAR(8) NOT NULL,
    full_name VARCHAR(100) DEFAULT NULL,
    gender VARCHAR(10) DEFAULT NULL,
    date_of_birth DATE DEFAULT NULL,
    city VARCHAR(40) DEFAULT NULL,
    signup_date DATE DEFAULT NULL,
    kyc_level VARCHAR(10) DEFAULT NULL,
    device_os VARCHAR(10) DEFAULT NULL,
    referred_by VARCHAR(8) DEFAULT NULL,
    signup_campaign VARCHAR(6) DEFAULT NULL,
    PRIMARY KEY (user_id),
    FOREIGN KEY (signup_campaign)
        REFERENCES campaigns(campaign_id)
);

-- 4. Transactions table
CREATE TABLE transactions (
    txn_id BIGINT NOT NULL,
    user_id VARCHAR(8) DEFAULT NULL,
    merchant_id VARCHAR(6) DEFAULT NULL,
    txn_type VARCHAR(10) DEFAULT NULL,
    amount DECIMAL(12,2) DEFAULT NULL,
    txn_time DATETIME DEFAULT NULL,
    status VARCHAR(10) DEFAULT NULL,
    bank_partner VARCHAR(20) DEFAULT NULL,
    cashback DECIMAL(8,2) DEFAULT '0.00',
    campaign_id VARCHAR(6) DEFAULT NULL,
    PRIMARY KEY (txn_id),
    FOREIGN KEY (user_id) REFERENCES users(user_id),
    FOREIGN KEY (merchant_id) REFERENCES merchants(merchant_id),
    FOREIGN KEY (campaign_id) REFERENCES campaigns(campaign_id),
    CHECK (amount >= 0),
    CHECK (cashback >= 0)
);

-- 5. Refunds table
CREATE TABLE refunds (
    refund_id VARCHAR(10) NOT NULL,
    txn_id BIGINT DEFAULT NULL,
    refund_amount DECIMAL(12,2) DEFAULT NULL,
    refund_date DATE DEFAULT NULL,
    reason VARCHAR(40) DEFAULT NULL,
    PRIMARY KEY (refund_id),
    FOREIGN KEY (txn_id) REFERENCES transactions(txn_id),
    CHECK (refund_amount >= 0)
);
