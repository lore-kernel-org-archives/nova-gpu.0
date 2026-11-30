Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796005427;
	b=YwvfbuqIA2eYZTGmCCLStOAI0uMcfPy4jeq5vd/ocpwvRmmv4DfuxLAzRHh92uoxI1Q8
	 SI7Ya6bvBGZMptpEW9WeNiYPTmaZStYC4KwWNT3ysgYnRztc4lkj937qC1sfXECeI9kjS
	 6bU7XbpIgCz01bzwDsnWnvLiS/HUDmmyrJzr9B2JmY6m70YtS5evls040AO+25vc3vt+Q
	 jTXr4RINXn1dCfO4V/dIUVHsTRS6y8SYlK1ZgKQhSIC4vF7l3pjp3BEJTFEhpwrWJp1VQ
	 TeXy9YUvOwBbUCXQWsnvgzbt8+sIy0je4BlbXAOfQqoq3HCTMwoUpzmrTfRocvxUsAQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796005427;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:From:To:Cc:
	 Subject:X-Mailer:References:In-Reply-To:X-ClientProxiedBy:
	 MIME-Version:X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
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
	bh=/g7bm0FKpPmQhAaEDpvYZDTYTmp4zXECXIausB+I/Yk=;
	b=eJFRE4Lm+fkyi1cGFiRVIsUdK1J94BJ+bG8U2Uj0M+VK8LJM3ozw6mPG+h9ZwtWF4Bz4
	 E4IHu5WgRm5GETqFZ0CcxVNJVrh6Yjaen8QG5qvBSLaqMUhurXjM1Lxv/J6XTdCR3dVDO
	 wkrtIZiRDT3XnGk1EDLZUNE+YZtu53ixTFq9X4VecT3lVRPR1q2011H8vdU+bm7x8oAkb
	 Fiyf4mxlXyzJvZJBXn4sEdWu8/7vVM9lk/9rG1IxCDxUWvrGWqNnvCVnbHt0YQvskszHn
	 sBG4lxQAE6UhQQ4l1IfBgHLiEvzqTHODmHsM7Wc5bJ8uidqqxgMlyIOEsFeaSnhJqSw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=AqT3IOKa;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.11
Received: from CY3PR05CU001.outbound.protection.outlook.com (mail-westcentralusazon11013011.outbound.protection.outlook.com [40.93.201.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCBA4606A32E
	for <nova-gpu@lists.linux.dev>; Mon, 30 Nov 2026 02:23:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CCBA4606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=AqT3IOKa
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=S5ChnD4gVpMSoVII7ss6oNvMXn7ocWsUn5hAKX0HRM7JlYhvkK+xTji2urMyz4tPRRlHCIhDzm3XCEQvZumnQmk/BLUhgf6SVVGcqBxVy08rKp7vZbT7ukbHDMc1sTshPRjaarIQ07C/834f4E0eTvl/LCTHGAci0e4i5tiSFWk8XB6fa9pXhZGOxEBqFq9/swUlvk0b4in8ogVQWIri891f5VeXRbnt3p/bJ4ba7C7WAyIcrFbg8xuo9tVT/3JbM5B7sm4Pdjz/b91T2y1lNVGKjRDNza8SbWU+7fpkwPKK10RR8mFtrPIiqqI2nKZQyO67bHzmgJGiZLzidiOPDw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/g7bm0FKpPmQhAaEDpvYZDTYTmp4zXECXIausB+I/Yk=;
 b=ejWt19VcW5HdX8kwNDDYBH8UUepkF65FlDMrTeohGdV8hISlVmLd5QyvCKYECjsgOYfi2fIXy1uIDqNSibrOSOpIFOA0XZkCnRgJwPYvDPs0cyhRnEY3Xyl8dNNLzqDcSvxzEOnFWUF8C6ARbBDA3etmMFhVIqoECCX/2BbzubJHqYAVBWQSW+nlqax5R+jRa0wmTikM2JGe4tz1xgq2LLqeHFEtU39BnQj+6IlzT/du3eo2szWU8kuuMEbcf85vw755ej1RuxRwexpXDZwslOwACQDWvvszaYa34PJLJEE4LryC1zRWli8/1Z/p+7JO1U/QhOdhDE6i3tfDCMttiQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=/g7bm0FKpPmQhAaEDpvYZDTYTmp4zXECXIausB+I/Yk=;
 b=AqT3IOKaNoABOrV63o0Mr4Y/1WLcKTlACRXmszcDXy85Mbz6LDY+PRC1yXd7lm904AjwXT9fkuGnanzPvHJSYRMNIfNFJBQ2eOKK9g70ETY5T3dqbNM8JWlPm+mmz87uSZJyOIVkhHebJd+JkGevVEePR0W64mPvY8u8R3yY5GN0f062VPDqL0nmZG1fMHHwN9PtGq6m7GJKdGEqtcnZtZxoI59nDT69TUwSp2U8ZNf3+dZlXF82KtVJ37G6vSzV4Mfit8D4YznGMKpcLVND+q4w3ajYydlfgWTkVzSlISWcZaF4dpOc+Df0Ho+VlnzTA+M6RzdH91b+JYQOyoMCtg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from DS0PR12MB6413.namprd12.prod.outlook.com (2603:10b6:8:ce::10) by
 PH0PR12MB7984.namprd12.prod.outlook.com (2603:10b6:510:26f::6) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.662.12; Mon, 30 Nov 2026 02:22:06 +0000
Received: from DS0PR12MB6413.namprd12.prod.outlook.com
 ([fe80::e82a:6673:4142:37fa]) by DS0PR12MB6413.namprd12.prod.outlook.com
 ([fe80::e82a:6673:4142:37fa%5]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 02:22:06 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 30 Nov 2026 11:22:02 +0900
Message-Id: <DN86R2Q8FJQ9.82IOB4A9ZO5J@nvidia.com>
From: "Eliot Courtney" <ecourtney@nvidia.com>
To: "Alexandre Courbot" <acourbot@nvidia.com>, "Danilo Krummrich"
 <dakr@kernel.org>, "Alice Ryhl" <aliceryhl@google.com>, "David Airlie"
 <airlied@gmail.com>, "Simona Vetter" <simona@ffwll.ch>
Cc: "John Hubbard" <jhubbard@nvidia.com>, "Alistair Popple"
 <apopple@nvidia.com>, "Timur Tabi" <ttabi@nvidia.com>, "Eliot Courtney"
 <ecourtney@nvidia.com>, "Zhi Wang" <zhiw@nvidia.com>,
 <nova-gpu@lists.linux.dev>, <dri-devel@lists.freedesktop.org>,
 <linux-kernel@vger.kernel.org>, "dri-devel"
 <dri-devel-bounces@lists.freedesktop.org>
Subject: Re: [PATCH v2 03/11] gpu: nova-core: gsp: return the static GPU
 configuration from boot
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261130-nova-r000-staging-v2-0-afd079026a61@nvidia.com>
 <20261130-nova-r000-staging-v2-3-afd079026a61@nvidia.com>
In-Reply-To: <20261130-nova-r000-staging-v2-3-afd079026a61@nvidia.com>
X-ClientProxiedBy: TYCP286CA0108.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:29c::14) To DS0PR12MB6413.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: DS0PR12MB6413:EE_|PH0PR12MB7984:EE_
X-MS-Office365-Filtering-Correlation-Id: c13b5728-f2c3-4f61-5378-08df4e88ba3c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|10070799003|376014|10067099003|56012099006|261021121427099003|261022075727099003|261102123227099003|18002099003|22082099003|11063799006|4143699003|6133799003;
X-Microsoft-Antispam-Message-Info:
	ebCWAGWH1uJ+VKc3Bd5xOx0LZdZa/suXHmMdPmqh7Jn3oYfd9XP9RdYrPKhf0h9AVhhlJ7d6BZGFUeYUyCsa7As+lO3KgyTfnsaL7vim5XfozcKm7DUB4pd29MBggJ5KnXZBP9vcr0pPKO5LL3WxPSvkdn/zhPZHhNtIX+ZITZs8VApmVN3nlC+Tw67fTYs9s0T9mK8No57apAPsvAMdbeMqCg8wR0wYVa6kgVYbo8a7DVYXo70U0pplPdsa9jYfIpUU8++tGPPcNgjS+cioGSvCVI03DxT4EH/HMymdCGXlYNUz+yH3b/EKJR2aJVz09ziqdzReWVUAIVpH4F2ZBW5hoZl0MLQLxD3LtTM6N2VcdHLSGbSWyEUcXewgnoZiodU6Ud5l2cM8Zg4cUUAS5YuVm5sifYHOEFbSlIgMmDbiHtWmTzOdtC7SIE+NHMIFGQFXWnCdUygxJngk3PD8ViJ6nOh68fHmmgNXj5ll+mLG7j4KOhyOcWwpONgSDrzYIwV5DBur1DX+1uQ1ldxPRUwkqr1z4MKH6eg7KjPBgfDQLXqwX3FYG0+rj4Yz1H4CKKA44gqBWJMnVyW3wDjZKrwfVZuiERKsGUZC29ZAWmfTE+0f6C+f0cP4GLCBDuiy+CAyxrROTFPKOwba/eAQcul65YYI+Zp6jIGk779Onog=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS0PR12MB6413.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(10070799003)(376014)(10067099003)(56012099006)(261021121427099003)(261022075727099003)(261102123227099003)(18002099003)(22082099003)(11063799006)(4143699003)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?bTArU0wvOWFoRDY4NGJMV21pcnBZTVZmdVFCQ0FhMkNFaC96ZnR4V29yclA5?=
 =?utf-8?B?b2hseHpKalcyVVdoOFRPbXJjTHBURmVVTmhaVVgzd1FicUZkdWdGU0ViYmpV?=
 =?utf-8?B?RzFnbDJsdlNEUHBOdE51bHROdkdpaExlZS93enVPR1hpWXA4YWh6UmhWZGhQ?=
 =?utf-8?B?RUdjMXB0UXd1UnNwOFZZanZiQnZlYUtBUmVkbEo1bVRFMTZzQkoydmp3Uk5B?=
 =?utf-8?B?Q2cwbmJya3pOWStERGp5U2drMmFkY3dSYWhMT1pkdThzRnJBK2JmbEwrWlRL?=
 =?utf-8?B?ZGNkQjRBdzArWUZ6eHgxdXlTUG5sL3JPd21SWk0zSEVZbnJpYmFPVE9lN0Z2?=
 =?utf-8?B?RXpmdDlEalFIQzZYZEJtMVVveDFjQ2lPU1VDcXFWU3g4L1VVU0RnK1hHOFZL?=
 =?utf-8?B?TWlUbHFob1B6dWtpWDBqbXpTN09rekRNdDJKNWhtMFAwVkxDTk9ZYUlISysw?=
 =?utf-8?B?K3J6SUhyaTh4VHh6RldLUkJyVUpmTi9NbU1hWW5tcjJMa0VJVVlVeFM4cVJn?=
 =?utf-8?B?azVUdjJrQkRYeWpqYXdZSDFEdmVvODgrME1DU0ZIblQ2aitraWhEaGlKSkMz?=
 =?utf-8?B?RDl5czFOa1VCRVRJWlQyRWJ0bVVQQ1FjcFBLUmNwUlZ1RFoyVHdDY3lubmtG?=
 =?utf-8?B?OTlScVUreHhaZldEa21HY3M1UWQzOVZmSkdjVUJTWHdxYWE5NzgxRElXenJL?=
 =?utf-8?B?WDJLQ282YmtMNm5Wai9ERjZqTkdMQVNEL2g5KzZ3T280eTFLVStpbTNKRmhP?=
 =?utf-8?B?NlhJcGRsWWJoWmgxalRqQTArNXA4QUZ6VXdMOHhlYndFSzFLTDlWLzJYby9p?=
 =?utf-8?B?bUJCRWdkT0lGb3g1bEdocWorc3FTL3AyQ2hsZ09jUkxUSHg4Tk4rQzBtZ2w2?=
 =?utf-8?B?MjlaZm0zNXI1amhWYUdNM0RpTjllUGFCUUtGd2ZUQ2Vqeit5OVhDZjh1bEth?=
 =?utf-8?B?UWwwdmFkSVlrcmY0SHBjcmt2TUxFbTcvVDZXV1d4TmhweXF2a2FiUS9mTWxZ?=
 =?utf-8?B?Lyt0a3VuY1ByQmx0a1VOdENjTFlsUGJvRFFEamNmUW53WEhwNmdsWXl1M3RK?=
 =?utf-8?B?RDdyaHJiV0xreHF0dnZwTkVmRmJRNnBaeFRtQmFtdnJ5U3UrZmc0T1ltdnhU?=
 =?utf-8?B?SGpnSW1ObGs5YUZYVFplWmZCL0gyV09PNmxTVWlPeHhxMENXRWlONW1GL2dW?=
 =?utf-8?B?Z2VNV2thOFgrRWx2d2V1TlBLNG1oRXVHeEh5L0N4UU10bm5mSDZrelRVemtD?=
 =?utf-8?B?UHduSjZGRWhFcjRtZThmbVlnQ1RPbitqZUlsV3lGWkxJenhkVjlyZkdxeDlw?=
 =?utf-8?B?TzNKdmhiUTFmTUYrd2lWQXJwdXRxOFdwRVFqQ0FTOUJGTzZSd2wvMmdyVEFY?=
 =?utf-8?B?N3VvK2V2KzRZS3hPQXZQV0I4RHNzcm5jbFRMRkFtcHdndk9hRXBwNWU2ZnBZ?=
 =?utf-8?B?VDF1c010VWhyWENhQWRVUkxvQ3h6U0ZlVjBQVDYwbzZsdys2V3FoWm5HZzJI?=
 =?utf-8?B?dko5em9xMFhEcE5BU1puWUtXLy9pL3hyUDZqWEJTUHUwNWtXNXBySllJOFNp?=
 =?utf-8?B?TWlHNWhJaysvZUJ4Y0hXNXE3cmFPWnV4S2hmUlE5d3Z2andGTVRxb3IvRFRO?=
 =?utf-8?B?UWtlMjNZRUpRNzROdHRBVGtnQXduQUhMMzl2L2FXa0dkY1MxVXF1eENIVzBV?=
 =?utf-8?B?YUVqV3VDSkFHcG9yQy9hQU5LWjhicHVwb1U2aW5BR1d3eTFIMnl4d1pPZDFF?=
 =?utf-8?B?Yi9kNm9hQktUazdJc0c4elpGclpwODloZzk0TlZhMFF4eHZwVFB0em5Yd0J0?=
 =?utf-8?B?VkJibnB0T1NyeDBCUUhkQlFJeHFMdjVLclVTaG9zQ0g1cXlZNW1SNnljcG5W?=
 =?utf-8?B?cCtCd1gvYzVzV2c3TGowc25VQTRHVmZDd295NG5pMXNna2l6eEw1cW4vUDV2?=
 =?utf-8?B?enJwQlhSbVU3Zk9UckxUcFducGVVOXpwd0c4M1dTTlRqb2ZQUmlqdFRQcVZH?=
 =?utf-8?B?bGxpU09WZUNzNndjT3VoWWZYT3VUbG9QcFJ4UXJpYnJmV2ptTjFHRWRVVmpi?=
 =?utf-8?B?L01vMkptWHg3M1NKcmlkTE9lKzl5aWlsbklBQS9UUzZXdlRYb1lMS2MxZzFr?=
 =?utf-8?B?NEpCRndHUUhRRDZKOWR0YUxUQU9MV291amk3Y3N2bGh2VVpnTFBRdWRsSUlY?=
 =?utf-8?B?Y2VuNEVSbXBNSWZUTlVLYXRtRVhVUGpnSy82cnU0dkMrSEJCclpzb1NOK3lU?=
 =?utf-8?B?MCtNdEo5MWNFN1MxQ2JNNERPOGY2S1RLejF2UUsremVHK0k5QTE4bVl4eG5s?=
 =?utf-8?B?dFdqU3RWc1dFQWFaR1R3eGJ6NkZiMFRBaXFhNFR3TWd1TTZINlJCSm04aWRk?=
 =?utf-8?Q?mMYZi49h6vIUPQRIZfBOmEQwwuDUfy5wAPI4ATm9Bqng1?=
X-MS-Exchange-AntiSpam-MessageData-1: 5i4hxo80u20gaQ==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c13b5728-f2c3-4f61-5378-08df4e88ba3c
X-MS-Exchange-CrossTenant-AuthSource: DS0PR12MB6413.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 02:22:06.3575
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: SNHc/cX0tS2VXVrbPXTJCpaHbUjooBz0qHo728sU35R//5WKz5xJITD8+7ttwSY9PFlEP6STq//bBAJyR0uFmg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR12MB7984

On Mon Nov 30, 2026 at 12:11 AM JST, Alexandre Courbot wrote:
> From: John Hubbard <jhubbard@nvidia.com>
>
> With the r000 firmware, GSP-RM reports the static GPU configuration in
> its reply to the GSP_INIT command that ends the boot, so the boot
> sequence holds the configuration when it returns.
>
> Nova-core fetches the configuration with an RPC command after the boot,
> once the interrupt handler is registered. On r000, the boot sequence
> would have to keep the GSP_INIT reply for that later step to read.
>
> Return the configuration from the boot sequence, together with the
> unload bundle, and send the RPC command at the end of the boot sequence
> instead.
>
> Signed-off-by: John Hubbard <jhubbard@nvidia.com>
> Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
> ---

Reviewed-by: Eliot Courtney <ecourtney@nvidia.com>

