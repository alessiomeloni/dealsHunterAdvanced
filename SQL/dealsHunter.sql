CREATE TABLE IF NOT EXISTS `users` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `email` varchar(249) NOT NULL,
  `password` varchar(255) NOT NULL,
  `telegramID` int(9) unsigned NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `email` (`email`),
  UNIQUE KEY `telegramID` (`telegramID`)
)DEFAULT CHARSET=utf8;

CREATE TABLE IF NOT EXISTS `channels` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `owner` int(10) unsigned NOT NULL, -- Chiave esterna users.id
  -- `settings` int(10) unsigned NOT NULL, -- Chiave esterna settings.id

  PRIMARY KEY (`id`),
  FOREIGN KEY (`owner`)
    REFERENCES users(id)
    ON UPDATE CASCADE
    ON DELETE CASCADE
)DEFAULT CHARSET=utf8;

CREATE TABLE IF NOT EXISTS `settings` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `channel` int(10) unsigned NOT NULL,

  `telegramFlag` tinyint(1) NOT NULL,
  `twitterFlag` tinyint(1) NOT NULL,
  `instagramFlag` tinyint(1) NOT NULL,

  `telegramDelay` int(10) unsigned DEFAULT 0,
  `twitterDelay` int(10) unsigned DEFAULT 0,
  `instagramDelay` int(10) unsigned DEFAULT 0,

  `startTime` int(2) unsigned DEFAULT 0,
  `stopTime` int(2) unsigned DEFAULT 0,
  `discountOffset` float(10) unsigned DEFAULT 0,

  `amazonTag` varchar(100) DEFAULT NULL,
  `ebayTag` varchar(100) DEFAULT NULL,
  `bangoodTag` varchar(100) DEFAULT NULL,
  `gearbestTag` varchar(100) DEFAULT NULL,
  `aliExpressTag` varchar(100) DEFAULT NULL,

  `bitlyToken` varchar(255) DEFAULT NULL,

  `igUsername` varchar(255) DEFAULT NULL,
  `igPassword` varchar(255) DEFAULT NULL,

  `twitterAPIkey` varchar(255) DEFAULT NULL,
  `twitterAPIsecretkey` varchar(255) DEFAULT NULL,
  `twitterAccessToken` varchar(255) DEFAULT NULL,
  `twitterAccesstokensecret` varchar(255) DEFAULT NULL,

  PRIMARY KEY (`id`),
  FOREIGN KEY (`channel`)
    REFERENCES channels(id)
    ON UPDATE CASCADE
)DEFAULT CHARSET=utf8;

CREATE TABLE IF NOT EXISTS `keywords` (
  `owner` int(10) unsigned NOT NULL,
  `name` varchar(255) NOT NULL,

  FOREIGN KEY (`owner`)
    REFERENCES settings(id)
    ON UPDATE CASCADE
    ON DELETE CASCADE
)DEFAULT CHARSET=utf8;

CREATE TABLE IF NOT EXISTS `shops` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  PRIMARY KEY (`id`)
)DEFAULT CHARSET=utf8;

CREATE TABLE IF NOT EXISTS `deals` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `channel` int(10) unsigned NOT NULL, -- Chiave esterna channels.id
  `shop` int(10) unsigned NOT NULL, -- Chiave esterna shops.id

  `timestamp` float(10) unsigned NOT NULL DEFAULT 0,
  `title` varchar(255) NOT NULL,
  `image` varchar(255) NOT NULL,
  `affiliateLink` varchar(255) NOT NULL,
  `price` float(10) unsigned NOT NULL DEFAULT 0,
  `reducedPrice` float(10) unsigned NOT NULL DEFAULT 0,
  `discountPercentage` float(10) unsigned NOT NULL DEFAULT 0,
  `coupon` varchar(255) DEFAULT NULL,

  PRIMARY KEY (`id`),
  FOREIGN KEY (`channel`)
    REFERENCES channels(id)
    ON UPDATE CASCADE
    ON DELETE CASCADE,
  FOREIGN KEY (`shop`)
    REFERENCES shops(id)
    ON UPDATE CASCADE
)DEFAULT CHARSET=utf8;
