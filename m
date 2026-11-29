Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.193.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795920982;
	b=cfltO7zKbVFZCIeEzIqy7aiEd6Xjx4JffwwmckEb65vv6HcJmmKU6X7a5yJ7tJCk9FeQ
	 xKVxw3arvC30kqvsfRUX5V7d9N10eZFamUFkbo37OpxapZu91Ok/aH/wg8NHryiQr6dPW
	 ksqEf1Ujj8Wl75hliW3SmoZ1oFaTk5WO1yx+rfJE3oGomJCdjekqKdw3X5spxyVi4y4DS
	 Czibqb+ZVsuK3C1KkiPlkS+oYm7Bcfl35LkvjhMfchBQ8PT4hy3xHcULhyLeDjXrptJDI
	 j0IFm4Mev9KsJP8BSfB0pM5k+E5yNDY8KrfWEU+ZU01CCANAARZTBZx+sS7CUR8wz6A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795920982;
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
	bh=5HFc2BibBVwH/BdJdHcicHGzS4NpVZBzNwQmFzWtqGQ=;
	b=ZOiFLbbQQRiJBsdfMlLuSCmGV1TLDNjenvzum5SgJ28svwQldJhKaKp5nBV312pEgKte
	 b7d8Kja8x/ymwLTtUm0cu0uywKzvyISy0L9h7LUA/fMugWXqxmoWhdq6HNjJFmEdkubSZ
	 09utnn4KwTpZ2OW7dYiKSolT6DI324ReR4+0PMOc2ywo7Jr1nMD2WW8ly2uMHO6i2fFpx
	 KGxb8kypuTsSbXZGSOcR7AU0Sm8uoLu+1QktJUwE7usbIFjU1GW4+3eSJrpYsFBG0njYp
	 U++TYJ5eDI3lozkw1ECgFsE0I8ZstfCYRLHodJklbo7B9+UbcEuiHo+rS24EJi8AbqQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=NWgH0D7c;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.193.52
Received: from CH1PR05CU001.outbound.protection.outlook.com (mail-northcentralusazon11010052.outbound.protection.outlook.com [52.101.193.52])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F162B606A339
	for <nova-gpu@lists.linux.dev>; Sun, 29 Nov 2026 02:56:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F162B606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=NWgH0D7c
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=THLZ2tKeyBxw4GHCX/A4cObwNJ5g216l7WfQiqdIYWOpQykSFMEUGldP1V1O+/+W1DH1lhOeSbnjmFYIDrOvYQnJdT7KYLlCeTRwtLpXpXPlUAAM7bZPkWYKf6KveXwWmRr8pjHQI4W4V5nKzqBnlPzDeW3f7KGAk9iGjXZS80yQUjeQEnOXZCoKeDLsbtYhiNfgSvyv5qsIZyD3KLfz47Mu15VWKRis3BhtVqQ1GiFzHnTJhVlzIWaRzvE7jDYpr0QJZUTLRawe0VepVE2Zf4Sl4MIpHczmfcEE8NWhCqfUvsVr5UdirMIswYoocFGbV+RxqsHOd6uOr3LbuePWpA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=5HFc2BibBVwH/BdJdHcicHGzS4NpVZBzNwQmFzWtqGQ=;
 b=t+1VY8CUn/gHolwNAOyqtWt0r7k0W/0DPbF44F09RxOID0sPx2pxl3TZc8LnOGDX+VaLQGWZpbT+1vnpD2A0y8nw5jNciD5HBOOFulEH34WANrFhOPuH5AOG3qUUiIhermq6NxinLQZdw2ic9FSJ1N1M1MuHzeWw564kT2KACsvfSu4eKqu7rA0FAUkzELEyjlHYET0OpeAnhx1SN5NRAgwhm9cIMGs8HgUaMaA7PbJqaSYrihLuvhWNcNRflgJJScgC46j5hGAGvyRcKe2ERKOzRlrq41KIhFE0tZro+jpT3OGgAqkTClShXfM834a5/t84aHlirXIsN5h++MAeBA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=5HFc2BibBVwH/BdJdHcicHGzS4NpVZBzNwQmFzWtqGQ=;
 b=NWgH0D7cUcr6OXUkFAZG5B94Gd2JLUEv2dz1LZaWvuYIQnZ86JbkOOJn8ESYXY3AkPp8iFxCOIHpCLFYkiPOO5EObqTMOTHViLa6QLGrPskPr4rq/cohXHHebJ5NVtH3pC0N8yJAGyJWDo2evTbp0jcErd5fGhQJI1gupKBJPGCRrZeIwCdiY3dFo6u86dMAj6+/Bqt/TZoWrz+ucjgH+wWJc8P2uu3aZ6JUExhlXdBI8m73UNoyFP/d8tM8MQhIJbSeDKihSyRSeEsl68tCxUA7PMUGjNhFAlR1hnvjfR9iKUaVZYbPJtAgsmXho9Eot91gTeDdCKjU8iNCTgkE9Q==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from DS0PR12MB6413.namprd12.prod.outlook.com (2603:10b6:8:ce::10) by
 SA1PR12MB7221.namprd12.prod.outlook.com (2603:10b6:806:2bd::7) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.662.11; Sun, 29 Nov 2026 02:56:19 +0000
Received: from DS0PR12MB6413.namprd12.prod.outlook.com
 ([fe80::e82a:6673:4142:37fa]) by DS0PR12MB6413.namprd12.prod.outlook.com
 ([fe80::e82a:6673:4142:37fa%5]) with mapi id 15.21.0662.007; Sun, 29 Nov 2026
 02:56:19 +0000
From: Eliot Courtney <ecourtney@nvidia.com>
Date: Sun, 29 Nov 2026 11:55:50 +0900
Subject: [PATCH v2 6/6] gpu: nova-core: falcon: load the firmware image in
 Falcon::boot
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261129-boot-rework2-v2-6-622f3560e18a@nvidia.com>
References: <20261129-boot-rework2-v2-0-622f3560e18a@nvidia.com>
In-Reply-To: <20261129-boot-rework2-v2-0-622f3560e18a@nvidia.com>
To: Danilo Krummrich <dakr@kernel.org>, Alice Ryhl <aliceryhl@google.com>, 
 Alexandre Courbot <acourbot@nvidia.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>
Cc: John Hubbard <jhubbard@nvidia.com>, 
 Alistair Popple <apopple@nvidia.com>, Timur Tabi <ttabi@nvidia.com>, 
 nova-gpu@lists.linux.dev, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Eliot Courtney <ecourtney@nvidia.com>
X-Mailer: b4 0.15.2
X-ClientProxiedBy: TY4P286CA0120.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:405:37c::9) To DS0PR12MB6413.namprd12.prod.outlook.com
 (2603:10b6:8:ce::10)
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
X-MS-TrafficTypeDiagnostic: DS0PR12MB6413:EE_|SA1PR12MB7221:EE_
X-MS-Office365-Filtering-Correlation-Id: 03af4feb-a717-41b1-0686-08df4dc457c0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|376014|10070799003|1800799024|22082099003|18002099003|3023799007|10067099003|11063799006|56012099006|261102123227099003|261028144727099003|261022075727099003|261022105027099003|261026140227099003|261021121427099003|261021123027099003|261022115727099003|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	lEeEmokoNlhbT1ARMt93lgqgARU58IwDtrffAQegjqdfvWtmfPhK3dwVVqDeD92MdI53r1RL/SrMLxg+aeznXdav/9YrZRTtH9wRe8XTAuQVudloKl+UOFyk3ZWahQ5ijNRn9FEN1trLP8kMKmkF+SQFmSpZZZI18owihR0QPapmS7M9R8VEhCp7bB/EcIkgOoecywiQZVl9WVSmmhzH8TJSXm3gctLzN6k04Zd8N/hNjLWWGre7vUjPwcTInjfJdwCJBEoE9+0S17USAwFUn5fq6XSTlz2/+mzgNutEVcALkcL6s/LJ/B2MV2okgATYp7JTqgBF34FxOUFgY+uGdoL1sNnjNBl/x5miZ4oyQMPW6UUsv2mevD1BDRq5GLXpHrbD9+JxW0c4Tt94GnQt4SR01M8/fkREmvaj5mrTQROVXjVAbaWmeDm4XyAD7RIE6FrH3avpPJLP1ly+mtpSFDXEBt1vPF5JM3/9ui2jmCA2LpuvChLHed1+bPlskA2P90lZ6sN1kIcLqLtcPFAgcptTbdDt0MQIYNXsLp+X0jlG7ukm9Z9lbBkNJ2sAIwKDcaHunS6HZfTjDA1MdK+BCm2nCmj+U/WeJR8S221n0s3wNNgeEKHGHfDnYVM2D9nal09Kc2WV6Rq0NOl4DOMRzXw/JMFNZuKLPWDhYglthP4=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS0PR12MB6413.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(10070799003)(1800799024)(22082099003)(18002099003)(3023799007)(10067099003)(11063799006)(56012099006)(261102123227099003)(261028144727099003)(261022075727099003)(261022105027099003)(261026140227099003)(261021121427099003)(261021123027099003)(261022115727099003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?UEdEZFUwYk9YRDRGTmozK1Zkc3hoZ3lOdm4rNmxpeVh1M1dWNEEwUEF5Vzhk?=
 =?utf-8?B?R25wUE1WMmo2QTUwQ1pyNGtoY0xFaGpXRDVMY1BlTG0xMXFrUVlGUEo3Qkky?=
 =?utf-8?B?OEpvZFhsOURuVGYyZ0F1ekVoWDdqR0M5bys3TXd0VGZuWURCVFJNL2tPSnB2?=
 =?utf-8?B?ckpnaDExb2VXRWNFeEgzQVgzak1qRGRpTGUvRmZORmR2Sk1oYUMrallvdlhs?=
 =?utf-8?B?aXZWOVdzRFJWQzN2bTV5VkcwelpoeGs1Ryt0a3FSNHFFYWFPSGpnRU1taHRu?=
 =?utf-8?B?akJRT3E5Rm5yeWZxUGlHRmRIQTdZN29oa2h6VWxYLzdOMkFTeEt3VGdKZzc1?=
 =?utf-8?B?NWVFL0xCbUhqZmtMUTlQL1JwMlF2WS9BT2pLOWFzU0tUVndnRjRyTXBRN1kx?=
 =?utf-8?B?Vi9kR1VtU1I2bVJRSlQ2dDhyY21lL3Nmb01YQ3hCWTZTUFpOcVY3UFcxU0RL?=
 =?utf-8?B?NnhaNnhQUWJoV1BXbi8vTTZtYlRVRCtML1drdXlUMDRVa0tMWHdRZXV6Q2pp?=
 =?utf-8?B?am1FSFBlcDdPcDlkWVRmbUJEZmRXdUx5TUgrUHdwcFg4Z2ZZTktOWkpPVTJV?=
 =?utf-8?B?OXQ3T1UxNkFlNUprb0tnZUlxTDZjQm1jN0w5eVdQMGcyMkhrTFRxNGJVd3E2?=
 =?utf-8?B?VVZOVHNwUDBsRGhjN2R4YzlnM3B6UWlrSEdtUWJKTWIyL2pHK2J4VXNPZms0?=
 =?utf-8?B?Rk81QmFiN1c0cGh6U2NoL2dHT2VvVVV6all4dFVGZEo2b1Z6a2VpY2pwSHpx?=
 =?utf-8?B?aU1lOWxJOGRwaUc3WDNQL29qQzlBcXZCdVBHYklpWlVDZGFCVE56cm5QL2xX?=
 =?utf-8?B?NVJzWmtaVlZyUk1RTUdya3d5ZW53a0c4RHl5TzBHZyt4UFlzYmFhbGowa0g4?=
 =?utf-8?B?UDBleU44R2tBYWtvYlhnVC8vVFVudjYySlpVaTYwMkYvWGVlMTlhYW8rUE8r?=
 =?utf-8?B?Qjh1TXMvN1VRMlVXcitHbmJjWG1kSnUxM0NkVTZTMTAvZDBxQTN5T0J4TVBj?=
 =?utf-8?B?NW4rQUxtNjBwZmtrQlc0KzNzeDRjTWdHcmtZdWpCTGkwZ3pCVTlyTlhyV3Uz?=
 =?utf-8?B?Uzk5UDQ2ZmVKRURNeGQ3Y25Lb3RNclljb3gyNlhiZzRrL3EyV1cybkFJUWQ5?=
 =?utf-8?B?b1htVE0vZ0FEdXM0cno3R2grN2VYZE5nckpHV1VPV0ZiR2RHU1RTemh2SzVm?=
 =?utf-8?B?WG1kYlRFNWViWmN1NEZrRDd1UlFianNJVC81ZTRMM2p5bE9DYVdvZWV1djhG?=
 =?utf-8?B?ZW1OTjA4V2twdEpxbVZZaHZVSXdMOUdIQkJhcFFLaFZvQ2lLNUN0L005V0dQ?=
 =?utf-8?B?WU9NL2tBRWFSTjNsZTQvMFVaZVlQcjRCWHIwWU94VStmY3hSK0NMRGd3Wmlu?=
 =?utf-8?B?REFVOW9SNUFyWGl3Nmsyc2dXamw1dWhuVmZ4T09jYmxud04zczcyWDZLMlMx?=
 =?utf-8?B?MHA3WFM5K3JiNTZSbWJrWVAvNHBvREl1ZmFyOG1VVHAxaTZFZjdyc1hMSEls?=
 =?utf-8?B?clhDbENGWE9ST2I1V1NmbHhsZ3IzM2plQmpEM25BekFaVEUyQ2c5R1phT0Rs?=
 =?utf-8?B?UytVN2s0WUVXeUNvZFJZa0VENE1STHczbUxuYlBYajM1blNtRHNJUDllck15?=
 =?utf-8?B?Z2duS0QyZVlkbTQrNWE1N2JERFk4dFl1dFFRY3FHaWN6dGQrSVBnWTQzM1hw?=
 =?utf-8?B?NUd4NDcrbisvQ29NaDhZWTVIN0lxVHZoWktQM3EyT3ZBeTd6OGZ6UEtXalR0?=
 =?utf-8?B?VnMvTUhMemg1TGhZRFpmM2lCZTh6YzhheDBuY253ZFQ1ZmcvS3FVVHd1TTBx?=
 =?utf-8?B?Nk9OdHI1NmNQdUxwWXM0NDZXS05ZZVpxelA0MWsvMElZS1ZXeHRBUVRDckRp?=
 =?utf-8?B?a3BHcWR3dEtLaUNKRnlsd2FraXNXQ2lObHB5S3ZGR3RETmt0VC9PcHdHdU5F?=
 =?utf-8?B?RzhHY2dsZXNSbFhVWkJiVVBTMy9oVmdMbXBRblRTV3NYWmJtVTluTTd5b0hG?=
 =?utf-8?B?TkxTVFhJQmlDMzlieUxmc1ZEM21iRGlJK3RHYWVsS05ENlIxSEVoenEzSG1q?=
 =?utf-8?B?VGU2MGt6bHdKQTFqUFkvKzZ6Yis1RUs2N0JyU0pvZFZ0bDZJblhVWXZTZVl6?=
 =?utf-8?B?TW1VdUc3MEFjMjlVZHh4Q3BNSU9RY3kzRThlVzNmWTlCSG54d1M3dFB3VGJ5?=
 =?utf-8?B?ZmdUZEFjOTZSSEREUDBSS1hxV2gvSlVsWnhENDNqbHBqdVRZajI3K05NMVV1?=
 =?utf-8?B?TWRubndsaXJ1eVJYNEdlMWJwc2M4KzA1ck9EbWIvUDFPdEMyQ1pvVXJHVjdy?=
 =?utf-8?B?QjNNRkZMU1RGR0lRYVBYQXdId0R1K2dpVVQ1R0NhTFhzRmNRbWVmWkJIZStp?=
 =?utf-8?Q?dbHvE1h9abBMwq4Osty140JKvsOvx0Zv/Jq2n1TyrR14m?=
X-MS-Exchange-AntiSpam-MessageData-1: rzDpkfkhhZYeNw==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 03af4feb-a717-41b1-0686-08df4dc457c0
X-MS-Exchange-CrossTenant-AuthSource: DS0PR12MB6413.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Nov 2026 02:56:19.2351
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: fcRfLGmOja8YK7mD/feIpyy/r7Qi4GTcU+wW2RQyc6mwN7aa6ETrCOWHDy6eiSXH/BBQep5b5sJj4soa4qDbJQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB7221

Remove the separate `load` step for booting falcons. This `load` step
was always paired with `boot` right after. It is simpler to merge these
steps and also statically prevents trying to boot a falcon without
loading the firmware first.

Signed-off-by: Eliot Courtney <ecourtney@nvidia.com>
---
 drivers/gpu/nova-core/falcon.rs                  | 9 +++++----
 drivers/gpu/nova-core/firmware/booter.rs         | 1 -
 drivers/gpu/nova-core/firmware/fwsec.rs          | 3 ---
 drivers/gpu/nova-core/firmware/gen_bootloader.rs | 1 -
 drivers/gpu/nova-core/gsp/hal/tu102.rs           | 1 -
 5 files changed, 5 insertions(+), 10 deletions(-)

diff --git a/drivers/gpu/nova-core/falcon.rs b/drivers/gpu/nova-core/falcon.rs
index c2fdb9e0f123..0a375394f71a 100644
--- a/drivers/gpu/nova-core/falcon.rs
+++ b/drivers/gpu/nova-core/falcon.rs
@@ -577,9 +577,7 @@ fn load_dmem(&self, segment: &FalconDmemSegment<'_>) -> Result {
 
     /// Load a firmware image into Falcon memory, using the preferred method for the current
     /// chipset.
-    pub(crate) fn load<F: FalconFirmware<Target = E>>(&self, fw: &F) -> Result {
-        let image = fw.image()?;
-
+    fn load(&self, image: &FalconImage<'_>) -> Result {
         self.dma_reset();
 
         if let Some(segment) = &image.imem_ns {
@@ -649,7 +647,7 @@ pub(crate) fn read_mailboxes(&self) -> (u32, u32) {
         (mbox0, mbox1)
     }
 
-    /// Start running `fw`, which must already be loaded into the falcon.
+    /// Load `fw` into the falcon and start running it.
     ///
     /// `mbox0` and `mbox1` are optional parameters to write into the `MBOX0` and `MBOX1` registers
     /// prior to running.
@@ -662,6 +660,9 @@ pub(crate) fn boot<F: FalconFirmware<Target = E>>(
         mbox0: Option<u32>,
         mbox1: Option<u32>,
     ) -> Result<(u32, u32)> {
+        fw.image()
+            .and_then(|image| self.load(&image))
+            .inspect_err(|e| dev_err!(self.dev, "Failed to load falcon firmware: {:?}\n", e))?;
         self.hal.program_brom(self, &fw.brom_params());
         self.pfalcon
             .write_reg(regs::NV_PFALCON_FALCON_BOOTVEC::zeroed().with_value(fw.boot_addr()));
diff --git a/drivers/gpu/nova-core/firmware/booter.rs b/drivers/gpu/nova-core/firmware/booter.rs
index 159d647e4293..20935e4de9d1 100644
--- a/drivers/gpu/nova-core/firmware/booter.rs
+++ b/drivers/gpu/nova-core/firmware/booter.rs
@@ -187,7 +187,6 @@ pub(crate) fn run<T>(
         wpr_meta: &Coherent<'_, T>,
     ) -> Result {
         sec2_falcon.reset()?;
-        sec2_falcon.load(self)?;
         let wpr_dma_address = wpr_meta.dma_address();
         let (mbox0, mbox1) = sec2_falcon.boot(
             self,
diff --git a/drivers/gpu/nova-core/firmware/fwsec.rs b/drivers/gpu/nova-core/firmware/fwsec.rs
index 143f79a559ee..e267ed77d158 100644
--- a/drivers/gpu/nova-core/firmware/fwsec.rs
+++ b/drivers/gpu/nova-core/firmware/fwsec.rs
@@ -402,9 +402,6 @@ pub(crate) fn run(&self, dev: &Device<device::Bound>, falcon: &Falcon<'_, Gsp>)
         falcon
             .reset()
             .inspect_err(|e| dev_err!(dev, "Failed to reset GSP falcon: {:?}\n", e))?;
-        falcon
-            .load(self)
-            .inspect_err(|e| dev_err!(dev, "Failed to load FWSEC firmware: {:?}\n", e))?;
         let (mbox0, _) = falcon
             .boot(self, Some(0), None)
             .inspect_err(|e| dev_err!(dev, "Failed to boot FWSEC firmware: {:?}\n", e))?;
diff --git a/drivers/gpu/nova-core/firmware/gen_bootloader.rs b/drivers/gpu/nova-core/firmware/gen_bootloader.rs
index 1095b8acfa78..a598eb451665 100644
--- a/drivers/gpu/nova-core/firmware/gen_bootloader.rs
+++ b/drivers/gpu/nova-core/firmware/gen_bootloader.rs
@@ -221,7 +221,6 @@ pub(crate) fn run(
                     dmem_desc,
                 };
 
-                falcon.load(&fw)?;
                 falcon.boot(&fw, Some(mbox0), None)
             },
         )
diff --git a/drivers/gpu/nova-core/gsp/hal/tu102.rs b/drivers/gpu/nova-core/gsp/hal/tu102.rs
index 80936194806a..2c95d178b020 100644
--- a/drivers/gpu/nova-core/gsp/hal/tu102.rs
+++ b/drivers/gpu/nova-core/gsp/hal/tu102.rs
@@ -97,7 +97,6 @@ fn run(&self, ctx: &mut GspBootContext<'_, '_>) -> Result {
             }
 
             ctx.sec2_falcon.reset()?;
-            ctx.sec2_falcon.load(&self.booter_unloader)?;
 
             // Sentinel value to confirm that Booter Unloader has run.
             const MAILBOX_SENTINEL: u32 = 0xff;

-- 
2.56.1

