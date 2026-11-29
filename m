Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.66
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795965094;
	b=hZxF3s9SdSUtl8VYdegQBSb8VSg4/6822i9aJ+ldHYaPyuhx+7fWp9d0xqv7BN7rXUy2
	 s2fvjaRqFfp94uIEr3Nv/NkDtQ4/+jXd+4FL1+uZkiK79DbnYXoGoXoCjOKKQwvF9i/OO
	 bSdbnoJKki00ROh9gz5wSwqjNwOjo71mhfZdkjElNrou5fUDQenwrjQkYks7I0RFtYn3E
	 AUgaAfFPEmTUTeV/CQGCCAeQh4L+J68ZsVIiFNkbESuMok5fCCrO2zv8oo+fD+K5+6ahq
	 LljYSVKnW/H+6aqK1hpmJebJlowMgvtuEZxpKdmBRYk1xIftaB0BYsJZ4chdwxT8E4w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795965094;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:Date:Subject:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:
	 X-MS-Exchange-AntiSpam-MessageData-1:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=j5nWt429OFCXppE8EEEbCpLKZbgDyPtQvneUP8eR0es=;
	b=3KaEz/vqquBYMW7MY+tWuYYB5qI00k5Wo1l+TymDgcdqFfArhzw1uYaO+rvLuMOReaoG
	 f37XjyT+l0SxLPQ1gsJOedlx80MgouIJzplRQ3je0ShPwGmd9FNsl2OqnrfhbZZAVzopX
	 OhcLHQdl156E53ylH57f0J4JUdSFHUjP1Q2UUhVj9ysInDwELykUsZk0RItEpTWGUbATV
	 a1ooJFcnquk7VgRuGDEAxexpxSfz4xHIy7EcsdBcKUgTbtAQwE4MRVjK5nLA1FdLK6FLK
	 Md8v8BcgXVzVppKbK8HLZ/G/t4FHX27nhfs2PNNbVQ5FZywhMlGb/Q3sv75A2ZOzYgA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=fzREooII;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.66
Received: from DM1PR04CU001.outbound.protection.outlook.com (mail-centralusazon11010066.outbound.protection.outlook.com [52.101.61.66])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7232606A6B9
	for <nova-gpu@lists.linux.dev>; Sun, 29 Nov 2026 15:11:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7232606A6B9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=fzREooII
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=uGQ4THRd5GKXBBjDaCMADNZvhL50xrcxodygUKqIlce4QbWfXMaSD1m8SJ6wIIwIS11YeNF7LqL2QKpJhh24JV0JQf0k9xy0zisUk8EMkaRkHeTVMtenwNtYwgcF4OSQ9+sxD5f50BR2Ka2cGf1uJzh2lAz4fe+1RJlrTU1mIHA44PZrUeyDQHFdWNOpwboQEapaTU1nrLQCIdjGzNKHqTeRwLekUi8gcyOw3loDAzgXp46diKFhx8G0QJPhKITrOtm0Kzt8GJxaFgtVUp7tgMPnyJUd/a+qEp9lb65LI1l21FqmaMZYBqQEXCE1THMgWPgXSreOGOsCs+rDz0Pm/A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=j5nWt429OFCXppE8EEEbCpLKZbgDyPtQvneUP8eR0es=;
 b=s8Sp55ahPI9d1xNo6C+dTrMQnnecJ6FONkbjxKVUAuSmUIvkDp5SAJ37EsGEjbANXh6YWUKeWYu/ibn7el9TF661CrvHdgi/d0YP1iirxi46aSqmzz2bA/7DUpaJNPzDZ8/yfvXZ6v4tIZ/rSz765RNnECh6xqK67WduMBQ+0GzcCQoxaqsxCUlojiW0ja5RcUGWXl215cCZQtziVUDRbBEBI+YX/3TjeR7SEZWqri35JvpThl1XIymdsw8yjl6d+OQ1VdjXmJTLUspLZ+tzMhoWcxHKGzr3kqYqCYCHjS0HNaPRix/WAYCkEWwA0HSlE3yAcDnroHiJm68IC72ogA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=j5nWt429OFCXppE8EEEbCpLKZbgDyPtQvneUP8eR0es=;
 b=fzREooII5LM1rnwaZYhasgF5494MrruP6zreqin4myPnfyGpslXHAt06r/pJR6s7B7QPCoz+i3S0EIM9QL+RmR/Y254isYoQMPVub+BQHV1ljyWzU8rtLqPTsf3GbpOXp9qLyeYq3ZolCl7egrEcVyfUQnxZxzIgSrDOOmrJIXI4K4TBRzxGmLZjW/Tby+8d2t/O6BOHgPkVri8lodSldEzJAAb+QUyskQ+px4lQxZu8VbP4J60VaaFn4Z0+/ixGJY1J3bFlvYt32nEr5LMxVleRIzeOfe1CQtNhIJ43DvNG8f6x7cWlNHJz8zzTYzVyXByzULvC1fL8yJMSI1z03w==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from MW4PR12MB6873.namprd12.prod.outlook.com (2603:10b6:303:20c::17)
 by IA3PR12MB524589.namprd12.prod.outlook.com (2603:10b6:208:705::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.11; Sun, 29 Nov
 2026 15:11:23 +0000
Received: from MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1]) by MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1%5]) with mapi id 15.21.0662.001; Sun, 29 Nov 2026
 15:11:23 +0000
From: Alexandre Courbot <acourbot@nvidia.com>
Date: Mon, 30 Nov 2026 00:11:04 +0900
Subject: [PATCH v2 05/11] gpu: nova-core: gsp: logbuffer: add
 LogBuffers::init_arguments()
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-nova-r000-staging-v2-5-afd079026a61@nvidia.com>
References: <20261130-nova-r000-staging-v2-0-afd079026a61@nvidia.com>
In-Reply-To: <20261130-nova-r000-staging-v2-0-afd079026a61@nvidia.com>
To: Danilo Krummrich <dakr@kernel.org>, Alice Ryhl <aliceryhl@google.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: John Hubbard <jhubbard@nvidia.com>, 
 Alistair Popple <apopple@nvidia.com>, Timur Tabi <ttabi@nvidia.com>, 
 Eliot Courtney <ecourtney@nvidia.com>, Zhi Wang <zhiw@nvidia.com>, 
 nova-gpu@lists.linux.dev, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Alexandre Courbot <acourbot@nvidia.com>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: TY4P286CA0054.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:405:36e::11) To MW4PR12MB6873.namprd12.prod.outlook.com
 (2603:10b6:303:20c::17)
X-Mailing-List: nova-gpu@lists.linux.dev
List-Id: <nova-gpu.lists.linux.dev>
List-Post: <mailto:nova-gpu@lists.linux.dev>
List-Help: <mailto:nova-gpu+help@lists.linux.dev>
List-Subscribe: <mailto:nova-gpu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:nova-gpu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:nova-gpu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW4PR12MB6873:EE_|IA3PR12MB524589:EE_
X-MS-Office365-Filtering-Correlation-Id: 36ab74c3-5677-43ee-5f7e-08df4e2b07c8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|376014|23010399003|1800799024|10070799003|11063799006|6133799003|261009223027099003|22082099003|18002099003|10067099003|56012099006|261102123227099003|261021121427099003|261021123027099003|261022075727099003;
X-Microsoft-Antispam-Message-Info:
	yv0Ifof/6sLELqrlsdyFqLIli6CcciwiN98XmxXYnGPgwV3J94y7IkAynDU6dcy44NdJlM4KZIj8m2UBBK0KHxKo63N6rpzFldszLf/G0k8DjyFdoPmFFWrMlnkc260f8m07rY3b6jXA4crsh9oeG6OYrgKY2g9Wth2K/m09uu1DCpvfQNVmy5Sg6Wm5IJeFZ2WUyJfYZu8VqrLRXqkp5oumXm1n5WXRrz21vqxElUMnaGx9F2AfzylSAX+dMl4UCdKp/VoWC+oyPFPoEddlUYBzXABcINuHDI6+pI7UQOTr4jG5EOpiqUIS9MqnYjdf9qeHbpJ2sQ8S5B9Pl5hbdQLn+W0FuGLO0HzrswHD9BRx4RBLsorBSZrqhhLFtwhcc2cpYMiY8r6pFDTp0IZCQWYCpBh5cnLWfXe4nmnUQR+EL4BVxQl9dGLxh4YXg0lPmyZoMK0Qgyyy3xN5qe8u3/1W91sC4Lpc1L111Wa9pqtee+koNeJi0mxztnLH064SagKhlkQrN1iCk3BYgAKM8fQnIZ8WSw7FCwSuA1TiauDWcwy1iFBs9HJcPlsvd6dPs/8E4ukiOlHAvMln/sOSad3iIhiN6DUt78Kxpoy2KxdLJvdFYxUtFYnNY5yIlsv0PcOyr/8R/S9bsqeCafc6j2adw3h3ZkOwNqN4KB8/6OY=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MW4PR12MB6873.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(376014)(23010399003)(1800799024)(10070799003)(11063799006)(6133799003)(261009223027099003)(22082099003)(18002099003)(10067099003)(56012099006)(261102123227099003)(261021121427099003)(261021123027099003)(261022075727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?TkxOb0dpcnowa2Y2WW1hSERTUi9BZ0x0ZDdVeGJsNitqQ0ZBL2ZJWFNYY3hP?=
 =?utf-8?B?TVd2eHBkeDl4NjRZdklmeCs5NGJDK1RzMXZQTDlZMHZWYTlReXRjMjZxZDFw?=
 =?utf-8?B?Y0ZLRCt1MnNYSjFxSnVtUjRqY0JFdzdtVXptaXV6TUNLUHJOR3FnbWlaSWhZ?=
 =?utf-8?B?Zk81b1hQN2NoRGwrc1BsM0hFKzVHSVV1R1BGdlB0M2R6T29GcDVKODlsc0NG?=
 =?utf-8?B?bmMxVWp6QVp3RXpCeXdxRE1GdVd0MkJnMDR0R2hwSmNTWTI0MyttaUpkM1Iw?=
 =?utf-8?B?REhvVW9ySzZRcG1VNUwyYmM3R2Q0YW5PSlRjMkZTUjJaQjRXU2FIY0hiVFkz?=
 =?utf-8?B?TFN2UkVMTE9pU1kzckQrK3o1MS9pUEJ6Y0ZhbzJLZmIvSGx3Nm93czRhSzBt?=
 =?utf-8?B?UG55cktFOERzQUI4MmtyeCtwV0FkYkdWUUN6ai9mbkErcVJ3TnBwdG9YaC9t?=
 =?utf-8?B?UUhLby9jbTgrdFU3Z2EyU3FXei80YklRWFZnU0wzUVljYjNnYXBPdDRMSjhN?=
 =?utf-8?B?MG95VUtEdVZ4U2ZUTzZxQjRaRzJVZ2ZpVVBYa1BkRXNTWW1SVlVPYWl3cG1M?=
 =?utf-8?B?UVNLbUtZOFBGQSthUzl2N3hJYnQrNnJlUng0YW5WYXBTdkNsZWd6emVJbVZl?=
 =?utf-8?B?YUNoOGg3S1pOaXhsZDlvb3cvV1dYbGd3T2owL2ZXRGpEc1FCMUJEQWVnemdO?=
 =?utf-8?B?M3puRUdYYzFkdjgwbGpoQThodnc5dit0dkNwWWhkd1picTJ3akI2YVBJaUs5?=
 =?utf-8?B?andDd0plT2NFVWFidlVjT2tGaUhKOEx2RkRYcFZhVEdtcEFyK3BldTNGYThz?=
 =?utf-8?B?M1d3T0RjNVRZaTduaXBmcVEza1ZhcHRNMDhRK09pTTUvc3lEUndhdDRLVW5P?=
 =?utf-8?B?RExvVks5UUVjUmswYStqaG5ReFoyN3RLYWxDSUNWTDc1ZEhFOE1lZythVk1N?=
 =?utf-8?B?WW5KdEIyRmlYdGw0Y1lsZFhPbldwTDlUT1RXMHZ0SkhKcmtLN1FMeVlBeHdi?=
 =?utf-8?B?Wng4ZDlIVzVIUHJFcWdPaW9EeVpoZEdzRzZQanNpSmFIQ2RidWZoSVcwRmpU?=
 =?utf-8?B?UUxZYjV2K2tpR2NJUnJid1JLSkprSGJBSXlDcVZNNnJTdHlkTHlsYU5zR3ZU?=
 =?utf-8?B?VXJNL3JXYm9uT0ozcU1JRkNjRjNWNE13NVdvaCtLWWdxRExQMUNKOENTMmhC?=
 =?utf-8?B?ejY0U0lsTnJkdXFmWVNYQmU2Vi9aYkFXUFRGQXRDcEtDa0g2am16SmJOd3I3?=
 =?utf-8?B?dVRDMlhXQm5CZ0NlU1cxeTFtMGRiUGpzWlJwNTZCTjIzbWFiZEtMY211U1ZI?=
 =?utf-8?B?U2RMK2hmSVNFTDlMTW85d3BwSzljbCtOUzI2UE9KY0NDZURPTjE2NXpCWnpG?=
 =?utf-8?B?NWxFNXpRaDNBWFUrOXFqclpJVkRuOE8vRFRIOHZFVjBwK3pzbkt2V0dzM3FS?=
 =?utf-8?B?UktHZXdIMTFpWmNiajQ1TXJuTFhMK1ZVWVNaRSt5UURuN2czOE5BUlNkeTgw?=
 =?utf-8?B?eDdjTVBrWVM4aitUT0k5NjB2YnNDenQ3S2E1NTlEbTVXQ2cwQ2xQRml1Z0Fm?=
 =?utf-8?B?VjdRWGRTd08vSmF0S1N6bFpFTy8wNnRiSmFrR2RpUGJiZE5vTDR2blc0S3Zv?=
 =?utf-8?B?ZEtUcDdKVlBadk5Ga29xOTdGQXRJSTQxRk5ja0o1ek05UVZ0RXFrazVmaE85?=
 =?utf-8?B?bysyaXlTS2dIdUtZSVdRVWx4UmJtN3prK3IxMk5QVTV6YWpGcy9KS3BGZ1FZ?=
 =?utf-8?B?eGFObE13aTVWWUQwZGtPU1Jkd044TEZsdWVSNll2elVFU2Y3WnZQOUpuU0VT?=
 =?utf-8?B?NXJzVml1U2FiQTA0bm9GdEdFQllHMEs1NWRHclpQaUdvN1dESWV3aWJyeGFF?=
 =?utf-8?B?WmF0b2tjR0dBZ1ZVZ0xYc2ZHZlR5Tld2YkRKNkRwUGxqZjhXNmxjNWtpY1M5?=
 =?utf-8?B?Q3FzaExNRnhaSVIwMi9ORDRsSlQzZ2pxbU00Z2ROaDc2c1B6S2xndGR5dzBh?=
 =?utf-8?B?ZWJWa3FYcHpoZDZmZnFZdGlFMkJLZkhpVS9sZjRQS2ZmNThSb0xoREEzbnQ1?=
 =?utf-8?B?Y1psdTQ3ZEh1eWdBb3BNUFNWcm1XR1NHdFBiMU8rMFcxNk1LM1BPTWVnSDBv?=
 =?utf-8?B?YlB3b295M3NWdFBEZGVzeTVOalF3U3k3eDV3WEVrd1AwaFVhSUh5VFd6MCsx?=
 =?utf-8?B?dkVPZkNsL2x3MTNRSnRrVkcwZTAxWXd0dFQ0V1ZpaHFtT1lwbkU5dFdqeFV4?=
 =?utf-8?B?SUtrWWlZbk1SRnRsbkNvYjBEK1FsMW9zdTRXakVvMGhUT295RjQyU0s1b3pX?=
 =?utf-8?B?WTBJYmh5YjF1ODJpdmQ5eGtoekwrMGpJbW9GY3kxZGZCcWxkTlZjbXNIZDJU?=
 =?utf-8?Q?aeORKn2GsGdW0CGqiHX9q0pxFWI5g4cB0LjjilepWZCGp?=
X-MS-Exchange-AntiSpam-MessageData-1: 2xpb0YCjA1+amw==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 36ab74c3-5677-43ee-5f7e-08df4e2b07c8
X-MS-Exchange-CrossTenant-AuthSource: MW4PR12MB6873.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Nov 2026 15:11:23.3074
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: uqOJS0GA4cKIdIeHbwaL9a047qkrIYd45d8EeO5oYzSxezgmWm1PCYZ9p7jZ2AKIYMfx2jNnHVHsLvqzAr+2Ig==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA3PR12MB524589

From: John Hubbard <jhubbard@nvidia.com>

`Gsp::new()` names each log buffer in the init argument array itself,
which requires the buffers to be visible outside of their module.

Move that code into `LogBuffers::init_arguments()`, and add
`LogBuffers::COUNT` for the index of the argument that follows.

No functional change.

Signed-off-by: John Hubbard <jhubbard@nvidia.com>
Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
---
 drivers/gpu/nova-core/gsp.rs           | 14 +++----------
 drivers/gpu/nova-core/gsp/logbuffer.rs | 37 ++++++++++++++++++++++++++++++----
 2 files changed, 36 insertions(+), 15 deletions(-)

diff --git a/drivers/gpu/nova-core/gsp.rs b/drivers/gpu/nova-core/gsp.rs
index bf0028e52e3c..eb5b62aa8bc0 100644
--- a/drivers/gpu/nova-core/gsp.rs
+++ b/drivers/gpu/nova-core/gsp.rs
@@ -137,19 +137,11 @@ pub(crate) fn new(
                         GFP_KERNEL,
                     )?;
 
+                    log_buffers.init_arguments(&mut libos)?;
                     libos.init_at(
-                        0,
-                        LibosMemoryRegionInitArgument::new("LOGINIT", &log_buffers.loginit.0),
+                        LogBuffers::COUNT,
+                        LibosMemoryRegionInitArgument::new("RMARGS", rmargs),
                     )?;
-                    libos.init_at(
-                        1,
-                        LibosMemoryRegionInitArgument::new("LOGINTR", &log_buffers.logintr.0),
-                    )?;
-                    libos.init_at(
-                        2,
-                        LibosMemoryRegionInitArgument::new("LOGRM", &log_buffers.logrm.0),
-                    )?;
-                    libos.init_at(3, LibosMemoryRegionInitArgument::new("RMARGS", rmargs))?;
 
                     libos.into()
                 },
diff --git a/drivers/gpu/nova-core/gsp/logbuffer.rs b/drivers/gpu/nova-core/gsp/logbuffer.rs
index 5455d990ffb4..a825cb57dba5 100644
--- a/drivers/gpu/nova-core/gsp/logbuffer.rs
+++ b/drivers/gpu/nova-core/gsp/logbuffer.rs
@@ -5,7 +5,10 @@
 use kernel::{
     debugfs,
     device,
-    dma::Coherent,
+    dma::{
+        Coherent,
+        CoherentBox, //
+    },
     io::{
         io_project,
         Io, //
@@ -20,6 +23,7 @@
 
 use crate::{
     gsp::{
+        LibosMemoryRegionInitArgument,
         PteArray,
         GSP_PAGE_SIZE, //
     },
@@ -90,14 +94,17 @@ pub(super) struct LogBuffers<'a> {
     /// Device the buffers belong to.
     dev: &'a device::Device<device::Bound>,
     /// Init log buffer.
-    pub(super) loginit: LogBuffer<'a>,
+    loginit: LogBuffer<'a>,
     /// Interrupts log buffer.
-    pub(super) logintr: LogBuffer<'a>,
+    logintr: LogBuffer<'a>,
     /// RM log buffer.
-    pub(super) logrm: LogBuffer<'a>,
+    logrm: LogBuffer<'a>,
 }
 
 impl<'a> LogBuffers<'a> {
+    /// Number of log buffers.
+    pub(super) const COUNT: usize = 3;
+
     /// Allocates the log buffers of `dev`.
     pub(super) fn new(dev: &'a device::Device<device::Bound>) -> Result<Self> {
         Ok(Self {
@@ -108,6 +115,28 @@ pub(super) fn new(dev: &'a device::Device<device::Bound>) -> Result<Self> {
         })
     }
 
+    /// Fills the first [`Self::COUNT`] entries of `libos` with the log buffers, under the names
+    /// that GSP-RM looks them up by.
+    pub(super) fn init_arguments(
+        &self,
+        libos: &mut CoherentBox<'_, [LibosMemoryRegionInitArgument]>,
+    ) -> Result {
+        libos.init_at(
+            0,
+            LibosMemoryRegionInitArgument::new("LOGINIT", &self.loginit.0),
+        )?;
+        libos.init_at(
+            1,
+            LibosMemoryRegionInitArgument::new("LOGINTR", &self.logintr.0),
+        )?;
+        libos.init_at(
+            2,
+            LibosMemoryRegionInitArgument::new("LOGRM", &self.logrm.0),
+        )?;
+
+        Ok(())
+    }
+
     /// Exposes the buffers in debugfs, in a directory named after their device.
     pub(super) fn into_debugfs_scope(self) -> impl PinInit<debugfs::Scope<Self>> + 'a {
         let dev = self.dev;

-- 
2.56.1

