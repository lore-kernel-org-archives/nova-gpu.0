Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.39
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796213271;
	b=qugmJ/aq6AbRvP9ntcN69rgM6olSV0YQRu/GAnSbIlf+z3GXQEWiVmQyo9yyntQCFV7M
	 Xz4A82JliZR3/CJuDfqpkmGYWWaUMZoHpvvvimuWmd4l3UJHk1+H9LCvq1wdlQzNXuHdB
	 hOQHdFXjQgzqirWw7wJLUFq2wfw/37j7v0xRGJSNRvjwcdsOo9WDOugUskPIgAMg6px2/
	 NiBfvbMN8N6Xcn2XhKcaPl8YwvxS3fP/d2oLXy60MFT0vUcqBlRWqhCcGrdwhdAcU+27e
	 O2C7LB9ByAxDeTSNKWgvfggN0nylAbkgr9UxYWK51CjNjNKB2aP824wfryRb0OStZog==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796213271;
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
	bh=o+azK1TS8eAclv25RH83rK82JKZPpanM2fy2Q1JdwHw=;
	b=W4O/7VR/pwMh7Z19QPBUIxOWoo1qs0Buv/ZJxmQ/0Mzb33/0l4SScRl5X6qK2tcSM/Ky
	 N68YKQcBUMswtZkpT/j7qP41wRjSykXbwvkYHROwUkjZ+ljUNQWD3qNsFpr97QeWvCBPD
	 JIHmVRaZK9HDr+F6byFcK+1gpdMVglaJGj9SrfXb6k2gHXIAW8g1J3ajmR+PMEjQ4pXmT
	 dGAM9PnNM7sYEVNywclMIyo8rYF/QiQFtuRM3+2OamP8z5X3I6Sc3vCcZ22BVgkEJe4Hm
	 pwBfPtklSQXLJzOkCe8zViIcLhYyQPeYaUnOxss9O0sQ4NnnuoS5ST0nYHvZbs2ok2A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=d6f5btOR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.39
Received: from BL2PR02CU003.outbound.protection.outlook.com (mail-eastusazon11011039.outbound.protection.outlook.com [52.101.52.39])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35078606A339
	for <nova-gpu@lists.linux.dev>; Wed,  2 Dec 2026 12:07:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35078606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=d6f5btOR
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=NN5I5e8SMm5rJEhJkxevSFQDwvvA7jB7OGZx2QNdJvUf+LiJRGvRmNre80z3OqNIFDG3X1ce/6kTmw8WrYKokFdfB4UuqBQ3jOqpGIiCgCa2PGM6Yq6I7UyM91s86DC164rifzAKVbImqDHdJXMsEpY/NkxaG+0bJCw2xpMbWvTTsDH8enRcRNO616q6R4hDBTHyn/vMA26OTqyq6Z24YyItBphNZjcwJpo/9KT+R3PX+v5YGOvzgHwV3p0bDL2XCi/H8ZXfT64RblnxZSoCS2xUO+0LudQafQxprBzRUOtElc5kMF2FTL//4Fx2d2nFEmfnx9JeJsq/Ij8/nEBnSQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=o+azK1TS8eAclv25RH83rK82JKZPpanM2fy2Q1JdwHw=;
 b=PaQkK9szGT6Y+ZQaPFTbVH/gtRaKV3IJ+GgN2xXmrGSPT9MjK/t05kyGrHXjZjpMvMFuEBlJYDwS4jX0ECpx1kFpVApsKdF8MtFyIuPg9aEUUEBRUrwnM9kKOZuk3CHsAyY/SIWsrS0CUzDobm3yEWcV46weB7Rx+Ix+GgUN1wkwRaN/6QMFnIt1//s52AiEXizVlUp+3VPoGN8+6E35S+RXicoXGf04oVpxdESLrhgD1pl/ccto0nReSWseZjMTZ1SF7tP/JpiEi4j5XKfzHt4Dc5l+VZdCb68YNmXKHPkmEDCyU+rQ7Lw4L7b6L1uyNaBPEc0F/NanBKvI7AUaAQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=o+azK1TS8eAclv25RH83rK82JKZPpanM2fy2Q1JdwHw=;
 b=d6f5btORuEErs8LdQlpYsNFACIuMEkbOMmJzq49emfyIaFkzn2xb7kg5ZnMm3tCl3kFhDQl8lbTbhfGfXrJLf//9psvQ/d7DzAhAK3scHrbRMZX/iDGJ4Tsf0r6/bqmgPW1NsCrrk/HiRj0rGTn+FrgIpoO+5zTH6XdteNhRRx9Y58tstMjvkN8G00G/Pq4aa1pCnXbQ79+DweVwZ3JONqWjAoN5s9kT3R0xarVa3yZIacUYyqaeY1OT9bVwxcJPJOUEVxZI4jSUPBkgM35b1unwnl4xZa0xKf9MfViGxIqSVtRkbSHphb3/amh6fQg1ztxkPwUoJsDxCenYn6X3XA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from DS0PR12MB6413.namprd12.prod.outlook.com (2603:10b6:8:ce::10) by
 SAEPR12MB181460.namprd12.prod.outlook.com (2603:10b6:802:200::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 12:07:42 +0000
Received: from DS0PR12MB6413.namprd12.prod.outlook.com
 ([fe80::e82a:6673:4142:37fa]) by DS0PR12MB6413.namprd12.prod.outlook.com
 ([fe80::e82a:6673:4142:37fa%5]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 12:07:42 +0000
From: Eliot Courtney <ecourtney@nvidia.com>
Date: Wed, 02 Dec 2026 21:06:35 +0900
Subject: [PATCH v2 3/7] gpu: nova-core: gsp: fix resume_gsp_rm()'s error
 messages
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261202-falcon-v2-3-33ed73a20796@nvidia.com>
References: <20261202-falcon-v2-0-33ed73a20796@nvidia.com>
In-Reply-To: <20261202-falcon-v2-0-33ed73a20796@nvidia.com>
To: Danilo Krummrich <dakr@kernel.org>, Alice Ryhl <aliceryhl@google.com>, 
 Alexandre Courbot <acourbot@nvidia.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>
Cc: John Hubbard <jhubbard@nvidia.com>, 
 Alistair Popple <apopple@nvidia.com>, Timur Tabi <ttabi@nvidia.com>, 
 Zhi Wang <zhiw@nvidia.com>, nova-gpu@lists.linux.dev, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 Eliot Courtney <ecourtney@nvidia.com>
X-Mailer: b4 0.15.2
X-ClientProxiedBy: TY6PR01CA0042.jpnprd01.prod.outlook.com
 (2603:1096:405:3bd::19) To DS0PR12MB6413.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: DS0PR12MB6413:EE_|SAEPR12MB181460:EE_
X-MS-Office365-Filtering-Correlation-Id: 89affa43-b39a-49e1-ce81-08df506cde3c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|10070799003|376014|366016|23010399003|1800799024|261102123227099003|10067099003|56012099006|11063799006|261021121427099003|261009223027099003|261022105027099003|261026121527099003|261028144727099003|261021123027099003|261026140227099003|18002099003|22082099003;
X-Microsoft-Antispam-Message-Info:
	r/79a8ZChGqy9kYlUKjpOhpMIOwGAGVLbh45QfO3QX0E9joVDq+Y+M/eumFYO+RRvUXNgE7HAZvJiZ2IVUtxiBqyDkbmvR9Yx1ltBmcQwxKQwCh9z0cYkleycN6r80fIOL+ziUZzM3QOhMopcVHvlesKT4D/XDAAkiUz+rbJ9HtZubjhT4nynmUFZXJwES0f9VGrEafkiTK3t13spzSBfAniEqHvTLYfXA17VkBSlS4/lnjU1zzlubqq0CwgkOMbQE7B7dCkMn3yaKEMTrYzScGMNsJqyq/SNnTSbyJ+QSdBwwppbK0jNqQ5W74E8njUU/yxhUJ96G5vfp5XWAMeRH5Oayte0E2K+c/r3Ai6H4HawdoEDjYzhnPy+5BkbZFF2L7sjLqRUAgSj2ePPZh6lis34nbZ1TgR4PNOZw65E5x7qsYkPRVHQEZQIRdcDJCssnL0Rp4q3qrtQBGoWF7XxWWfZJ9TKSaK2xwH9awM9QeOIaVOp6/EHojaNjtvBqgUymiKm0swwh0XWf8vkBxHAmh2ObvIzQ6xnkR/uOORxInzimJWrnAy428+7sw97uSyH+HNfiPkaiqNz9s1IY7fTtW+wgvlf2ntZm/N5Z3qvSlZliLg8GqrnmATgAVNKLyj4R0zV5jmcgqIdlAkbqu/XqtgtJ8yw+7xzCtoVxIt0zc=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS0PR12MB6413.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(10070799003)(376014)(366016)(23010399003)(1800799024)(261102123227099003)(10067099003)(56012099006)(11063799006)(261021121427099003)(261009223027099003)(261022105027099003)(261026121527099003)(261028144727099003)(261021123027099003)(261026140227099003)(18002099003)(22082099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?NzFjU3RycE9YcHYrVWcwbVQ3UnJGeEZGSURna1F3THE5NjMvNzlkRnBvSWJa?=
 =?utf-8?B?WUhPUFNZRVR0RjR2RUtKSzlublFkWFAxY3pocjVJNklrbWU2cmE0V05CdW9P?=
 =?utf-8?B?dllNRm5VSCtXQVc1N2l5Rmxvc09WOHN5b3ZoZ3lYWFBQREN4a1JQWHA1SXZE?=
 =?utf-8?B?ZmhpcEhpcHBJdEthS1diZ3hpOXZJQ01pM0c5R25oL243TDFReUpGWjV5cVd2?=
 =?utf-8?B?MFloaVoyOCtVSlFRU3BESi92Um1ma2ZmZTFDWWtoREIyditCUW9HWGhqNXJm?=
 =?utf-8?B?TUN5N2VLY0F1NDhlQVQ0a2tPTzBrTEpjaEx2MG1LcnNBZ2ZCbkNBY2tQU2gr?=
 =?utf-8?B?NHZ4UkUreERWOTNrN3paRDBDZjBwbjRlMWkwMk9xRFYvNWU3MTZZVjVJbnkx?=
 =?utf-8?B?cnpweTRiUnN2bXQxbDVhamw2Z1NZNVF4UUJUaE84c2UxclkwaFR3VjErVERs?=
 =?utf-8?B?cWtUT0JlVEF4SVFGSEhySVBBQS9xZXgrbVBRRWdDSU00c0JsaktCVmRKazk2?=
 =?utf-8?B?bUFrcG1acFliVysvcnBrMFFEZTl6amg2M1RVRG0zWkx1UGdTZmdydjkrajFQ?=
 =?utf-8?B?QlduR3lqZlcvbFB5dzZzbmVQMHJHeXdlT0YwSFkyelBEcllyVFF3cGtmN216?=
 =?utf-8?B?dm5FQTR1bFNFcXJCK0tENjJmb0JQNzFOeEhXZUY5ODBZWlFiVEVVZnFmTlNC?=
 =?utf-8?B?OUc2dytGK2J4YnViWlNKTS9SNk9nZlVBNHQyNldXSHJmeUx4QkcyYzczNC9m?=
 =?utf-8?B?YlkzdTArSnE4QzVIV3czMW00YjRpc1diNjY1RlNFSERpU2MvVU9NVHloLzlY?=
 =?utf-8?B?TGxNZ2d5UktFNkN6UUVBSlczYkN3UVZxVnc3QjZIYXgzaW5haFliU1lhbW5R?=
 =?utf-8?B?bm1iYkJhQ29iNEQ5SmJiMlM0UU85WmZOOGdyMGRsZDhicnlOMlhPWlUwK2lB?=
 =?utf-8?B?WTR5Z1A2T3V0dzREWS9XbnBjeCs5RFVPa0ZoNW1RbVF2a0svYTJmUUlmcU55?=
 =?utf-8?B?QW9mbE5tMm5mYlBDdnd6ZEhlS2x6bXY3WElSOHc5elRpeGJnNDNwNGFtL0R6?=
 =?utf-8?B?M0lQM293VUc4UXdVT0NoQ1VrSVJhR01RdUMrak5IQjhPTU4yd0V6dmxKS3A4?=
 =?utf-8?B?cFh4aXJBWkFRVFQ1QkordWpEN2dSeXhrOXNwazFML1hXRW1CazdyUkVDS0po?=
 =?utf-8?B?WGhha0JLSmpkL2NvalV3dlB1ZjUrenNWaHhlOFV4Z3pvdjFZYUNiMytBY1pX?=
 =?utf-8?B?bmpBcEliRUN6N2dybkl0cnU1SUt4N2F4eFZiTG5JYmt6VjNab0VUVXRicXNK?=
 =?utf-8?B?TWduZ1QyalE5N1dzSnNLY25Db29pVjRzU3BGb3JLS09RT2JodmlLS2NxSlhO?=
 =?utf-8?B?ZUVsNUI5blV1MkE2a1lBTHZodHJHOTF1Z2tXbGVSZEU3L0swWHgvQ2hlRGJl?=
 =?utf-8?B?WGtpQlZMc0kxYmZBZERTM0M2TDJIVHNMam0waENKclJVa2RkKzNLUnpPdXBz?=
 =?utf-8?B?SEJWS0lzSTVobEhxUUN1WEY4RmZVNmJjUmhJYXIrbGpodFpUak1qWlJBRDBi?=
 =?utf-8?B?T1c0c2dBNVJyK3JaTmtHVkFOZ0xiUXFQd1Iwc0V1ak0rVzA0Si9LVURBYzRn?=
 =?utf-8?B?VEdQNkVINEFnMzl4ZEd6aXVhWTBPZ2lnejh6ZGNaTThLTFMyRWFpa3dWajRt?=
 =?utf-8?B?YVZkeWh2aVF5dFBvWUdPaHh2UndXK0VXaUp2WFJWd3VQQVMwMzF4K0k4djFw?=
 =?utf-8?B?b0JOWDB2a0xNMmNCelRIQmlzb05NeXl2MDFyQ0VaTDd4OFdXL3BqdkJtQkhk?=
 =?utf-8?B?Z2xjcDA2eFdoMUs4U2dvY09uZDZhNHdOTGtsRXNPZTZwOEZaMTV3WGxoVE9p?=
 =?utf-8?B?ZU9PUmlWTHBuaEU4TE9TNnpMMHM5NUNYRlJhN0RXeWdpaTF5eFRJOWJyeEZQ?=
 =?utf-8?B?WlpmejlGN2lCR2ViSFROb0Y1ajlhSTgya0VySmgwbEJLbVJVK1FEaWpDYTJr?=
 =?utf-8?B?NFVtSUUxRFJQT2pvd0M3cW5UNm82RlpET0FQZjF6eU52UGdPekNTNTN3eDA3?=
 =?utf-8?B?cE5YbVR4S2VXNXRjWGJldFRBUG1HVTFBaUNISDg3OVpjaUpFMWNjaGF4T0Q2?=
 =?utf-8?B?ait1Q0kveVFTUDAxVERzMDdiU21NMU80bm5ZWGVRWDcwMU5RMzhtd0RkWmQ5?=
 =?utf-8?B?RDhVb2VYMENlSUh5M0ZWQnJLNWNFTGh3ajBvNHVmMTJBUkxIL3FQOGhCNVEv?=
 =?utf-8?B?S1p6TmRmc0lTSk5WR25IcDh0Mm5ZSXF1Z2pNN09CdkFldFlBOEcvVm14MmxY?=
 =?utf-8?B?eVBGWkUyOFpoeDB1bUNuYTRoR0krZjdLc1U4d2NOZ0E1b3MxbGx0RmgyTEsw?=
 =?utf-8?Q?2m01SZP0qehKafYj1zR+/ZxrXDdfjAFS4BF5l+F0OOaCy?=
X-MS-Exchange-AntiSpam-MessageData-1: gVyl9xzrAHz1JA==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 89affa43-b39a-49e1-ce81-08df506cde3c
X-MS-Exchange-CrossTenant-AuthSource: DS0PR12MB6413.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 12:07:42.7000
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: NYpRvA8jI8/Stk31mk2YPuFmSzEvMe8ns9Np3KsEq22SWDJFSmFSVgdELb+0Kisr9CiIW477yutq9WVoHvjoUw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SAEPR12MB181460

From: John Hubbard <jhubbard@nvidia.com>

resume_gsp_rm()'s error messages have two problems:

* Both messages open with "Sequencer:", which assumes that the function
  knows which code is calling it, and that this will never change. This
  kind of tight coupling is almost never desirable in well-structured
  code.

* One message prints the SEC2 mailbox value in decimal. That needlessly
  complicates looking up the error code, given that Open RM documents
  those values in hex.

Remove the sequencer's name from both messages and name the GSP-RM
resume instead, and print the SEC2 mailbox value in hexadecimal.

Signed-off-by: John Hubbard <jhubbard@nvidia.com>
Reviewed-by: Eliot Courtney <ecourtney@nvidia.com>
Signed-off-by: Eliot Courtney <ecourtney@nvidia.com>
---
 drivers/gpu/nova-core/gsp/load_exec.rs | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/nova-core/gsp/load_exec.rs b/drivers/gpu/nova-core/gsp/load_exec.rs
index 9b6b37556367..5148ea1c199f 100644
--- a/drivers/gpu/nova-core/gsp/load_exec.rs
+++ b/drivers/gpu/nova-core/gsp/load_exec.rs
@@ -53,7 +53,11 @@ pub(super) fn resume_gsp_rm(
     // Verify SEC2 completed successfully by checking its mailbox for errors.
     let mbox0 = sec2_falcon.read_mailbox0();
     if mbox0 != 0 {
-        dev_err!(dev, "Sequencer: sec2 errors: {:?}\n", mbox0);
+        dev_err!(
+            dev,
+            "SEC2 reported an error while resuming GSP-RM: {:#x}\n",
+            mbox0
+        );
         return Err(EIO);
     }
 
@@ -62,7 +66,7 @@ pub(super) fn resume_gsp_rm(
 
     // Verify the GSP's RISC-V core is active indicating successful GSP boot.
     if !gsp_falcon.is_riscv_active() {
-        dev_err!(dev, "Sequencer: RISC-V core is not active\n");
+        dev_err!(dev, "GSP RISC-V core is not active after resuming GSP-RM\n");
         return Err(EIO);
     }
     Ok(())

-- 
2.56.1

