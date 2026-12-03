Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.196.96
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796336009;
	b=xyF6wevalt664snQ/NTGU3oLlyNk7A8OYpsLIRD7VhhAHrLPbD7IctZVJEzxpEh1Joop
	 nS2dx43D81jKgwoc/GlKRluIhDJreGDSwfucWOlJBwWH0Y1geMaVlH3eoHZ01/PpJ08Yg
	 F8RoBcLbzEyJwNaIsjcfFihKiBpfofL+6Flbbslt4kHQdC5yUHTmH4IZbkLLP8TtB+bYL
	 rZwD4KRl3oivb2Sl+KHVb5P6Lyd6oEnmeiX1hzorgjcHDU+rTQf7BnAmb6k6r6xo/cnoO
	 Jg7pbKG55hFtBXXgewPivEa/NxoecgqrNeVr51IanieJpSmEiEvh0/GVg0RRyXbg6KQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796336009;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:To:Cc:Subject:
	 From:X-Mailer:References:In-Reply-To:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=UeMtCPaC3PLZDHiTVClzLoidIqLBYWAEHOIwEe8YrGo=;
	b=MKVn1c/y4SZD+V0sXuE88AUnlMpUTB4IUHzsca3Wguy6mm2fCmRIJcbPjhgPWnypqASq
	 UExw/xH4k++PlEE1UqtXWS/sxa5Q0it5bkY9ZUcQpkxAYivmvWQLu3JRz/AAphqyjmtJk
	 6H550KPV0XIdukp5tuoP+E5IBngT2WS2ildzloxBbSvpYlNE0bkhxkpvwrT7PqWmlmpPx
	 8aOUontKJztFknF8tLMme3HmcXJFxsCqhjs2hQL50md6WtkrAORrBbWonIpJZDFEWLZoh
	 oAj7WcFOieZYoMrhctfTtrHRDSApHfmaLueRNuBcffZI5/K1Hn+2pwdJuVOqt6RkeMw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=garyguo.net;
	spf=pass smtp.mailfrom=garyguo.net;
	dkim=pass header.d=garyguo.net header.i=@garyguo.net header.a=rsa-sha256 header.s=selector1 header.b=0KxEbTyR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.196.96
Received: from LO3P265CU004.outbound.protection.outlook.com (mail-uksouthazon11020096.outbound.protection.outlook.com [52.101.196.96])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5431F606A32C
	for <nova-gpu@lists.linux.dev>; Thu,  3 Dec 2026 22:13:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5431F606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=garyguo.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=garyguo.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=garyguo.net header.i=@garyguo.net header.a=rsa-sha256 header.s=selector1 header.b=0KxEbTyR
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=MZpxh4UmgIMGMwrEaaTqqbR+MbVxfhr1n4l0S2aEnfPxglJrPuDf13hqPoluiTUEexKxi3bCTV0qhVMjQc+HdYSo6zfvnyaOPOK1dmvLZGY2TFJsXyBDxN1SPpt8/V5HSfu0uJVkCNCZSlDv95CbEO5uAphpu58dtW7Ud2WT6/xvKK5lL+636jRETd+qvPoWNijNMq/6NgGQLJPPdutvUtwEegC7mLwMHsBPSagHsw7edp9PIS/fXs9qjo+lr9Zf558xQ+AY8Hqo9Lb6mwT8QiczOrp8Vqww16cUSVOZVLvoejDq80bIXMD3bxN8UxiHneTCYpBSqHrGzfPfI2iFxA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=UeMtCPaC3PLZDHiTVClzLoidIqLBYWAEHOIwEe8YrGo=;
 b=lnYIxFp5b/70uQTLsbSEgV39AR1WdjvR+E7jNPCDLYt8Yg9gH//Y2pBM11FcoJq7VZQavNjj+cMoNXk9x82MtDw1g4MmEGs1zXUEw/Hgxu9UU9rztg/YoISzJPNo/ffkRdYG5f5nAluoME8szu4q6gwi3IYATtYxN2SHdjOwra/NrCM6127LfTob1s2vLurOODd2b5bwP1PViFmPPXeC0nQD7CJ+BpB89ZFn7SMttds4876XSD0xr0pPGl9jWCrS/mwpKgq3I3MF4WD5awfakDcX2QW1ncfm1/hFtvhuF4kgUtkV0sodKUgztISrpDYeL4USxNWYcQjLgLjNk9iT+Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=garyguo.net; dmarc=pass action=none header.from=garyguo.net;
 dkim=pass header.d=garyguo.net; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=garyguo.net;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=UeMtCPaC3PLZDHiTVClzLoidIqLBYWAEHOIwEe8YrGo=;
 b=0KxEbTyRRga6JEn+fS43qqdwNrXzgvBpsmdljudYDeppEJzR4LfQ0D67MJ4YAK8OZ46uEZBlFm3QgVGOHabzvUDUdSWUvdfFLa1VXLXzV+OA691mJNg7aQYK6IgHuYXjy4YlrpW5VsTGqjMCGBhigau9HuQm3tPt7IRznmT0fhI=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=garyguo.net;
Received: from CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM (2603:10a6:400:1cb::9)
 by LOYP265MB2048.GBRP265.PROD.OUTLOOK.COM (2603:10a6:600:110::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 3 Dec
 2026 22:13:26 +0000
Received: from CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 ([fe80::55f6:f98b:7fad:c6e3]) by CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 ([fe80::55f6:f98b:7fad:c6e3%2]) with mapi id 15.21.0688.011; Thu, 3 Dec 2026
 22:13:26 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Thu, 03 Dec 2026 22:13:25 +0000
Message-Id: <DNBFYWMB2TCU.2MDDNNP54FYNW@garyguo.net>
To: "Danilo Krummrich" <dakr@kernel.org>, <acourbot@nvidia.com>
Cc: <nova-gpu@lists.linux.dev>, <dri-devel@lists.freedesktop.org>,
 <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH 1/2] gpu: nova-core: mm: document fence signalling lock
 dependencies
From: "Gary Guo" <gary@garyguo.net>
X-Mailer: aerc 0.22.0
References: <20261203215019.2870117-1-dakr@kernel.org>
In-Reply-To: <20261203215019.2870117-1-dakr@kernel.org>
X-ClientProxiedBy: LO4P265CA0187.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:600:311::16) To CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:400:1cb::9)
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
X-MS-TrafficTypeDiagnostic: CWLP265MB6051:EE_|LOYP265MB2048:EE_
X-MS-Office365-Filtering-Correlation-Id: 6bfbbee8-75c2-4618-b108-08df518aa70f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|10070799003|366016|376014|1800799024|261022075727099003|261102123227099003|261021123027099003|10067099003|261026121527099003|261021121427099003|261009223027099003|56012099006|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info:
	Pdy5z/lnzldNy4fC/I0p1qI3bavhY2ZFO24Yxgx0wiK9W5a3oJMdTpqNu6EjQg1JqAzuzuzWv/sMzsltu/0tPEHCdQd810p++/ghQz9WEmRJiotu6IfErEmtLIYalVxiup2L4zhUPl9uVmwvZ7x7u3AwprA9R11PXdDKPomfawt72EaJNHAuZwWtMjeQ3uYH3N3ucuUY76oN3OSqB43wPBWZqsaKSAe9OM+pU1amEeEm7quIO2JE3V5KRcJeSAmwOD2vvz58LvbZa6E/XYwHP1KQEQqgfJFAkpWQH5TAt1enPuPfrL0XpLPhYAYaEmKv8pkR/qxL0tOIb1/16UTCm7cpfTu+kMO2DJ1Geh1zc/u8ndC85z6c4sJ51p0nBFMrFRa2cdPYwNVSN2SC9YrdbeM/VDZb59ZxGkTXHh+OjwxPRFEvkaaqzS0Oad8e8AsnGb/kS+UN8mSWvuhkT9emuvye7n+O+QflgxroOY0et55ys1HGa4db3uMKzsXFq7BvDu53RWR1M4Th8sAM5GMZ3VpvjxbtOuv402ysw3KROTt56hBgojw84lNvtWUMQ0RQ4eQRT/7MgW2r72eHckuJQQRLSvVtc9pHa6p5hPYxqMvcUNu1VIkfv4gUNM8Y87P8
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(10070799003)(366016)(376014)(1800799024)(261022075727099003)(261102123227099003)(261021123027099003)(10067099003)(261026121527099003)(261021121427099003)(261009223027099003)(56012099006)(22082099003)(18002099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?Q1o3QU5uZ2Vtakg2dWdtQ2VsWGwyYXNuektINVFKK2thVzNEUk5IYm9kUXJu?=
 =?utf-8?B?ZFJHMzhLdzRXLzQzZHJIZFB2aW9KZnJOdHJJLzlockVrdmJVRFpxWTFDS0ph?=
 =?utf-8?B?SVdpUXM5TUNMSlByeGZVbHMya3ZBb0V6S0xnaHNlYWxSMmw5c2J0NE5PVjhV?=
 =?utf-8?B?SU0rL3hqOTZGTWt4NFNXdWMrUXY1U05TT29CZzF2U2hvZU9lc1BIaXVzYldm?=
 =?utf-8?B?N2NhNHJlMENBb1BuTDNHekRRZ0Fpd0hnTTRMMEFYZk1vb2Uya2NWcEdKOEV3?=
 =?utf-8?B?S1QvSE9wWDdwMDQvNmtpeGllSWFHRkxLR3YrK1dhVFV4aitzV2dZd2hyYmVG?=
 =?utf-8?B?RVV6dWVFcGRvZkdHR1oxeHRqeC9DekNtbTZQOXlTT2ZoZG8vUE9BVjhUdG9y?=
 =?utf-8?B?QUVpdGVtMWJvTERhTElhbzB1SnpRRU94MVVFT3NaUW4wRmpxMGxQd2VvaTZ3?=
 =?utf-8?B?Z204SjFSVzA0emZVUHJQcDh4VFFaUFRZdDUrK2oyb29OZDZoQ3FZT0ZJTURL?=
 =?utf-8?B?ZXl4YW01V1pvOXN1K1RIWENoSVUwblZpem1EN0VZVG9nTE43aVY2Q1UyNG9z?=
 =?utf-8?B?MXY0cXBIQUhHa1RkK3hCK1B4c2s1L2VZS2JkZGJHVU40RmtzZnFVcktUaHNC?=
 =?utf-8?B?Nzh3SGFNdXR2YmZlQVZUbm9UbDliZm9PS001RTZlVWdWZWFCMnBZMGg2cGtO?=
 =?utf-8?B?N3g0ZHlQQTI5QnBKY3NrRUlTYml4emVhWEp0VDhROHl0YVJ5c1V4TVhyRVdT?=
 =?utf-8?B?dVFYRkk0VTU1NTd2TVlleUxxWFFJNzhmWDZvMSt3cEtXWUlXWDkrbUdOZVNz?=
 =?utf-8?B?TWR0Z1YwdzJVS2Z2d09ZWWpFMGVQOHJjUFlGZGpYZ0IvVXBCY0d3V1JHb0t3?=
 =?utf-8?B?U0FRTkp5aGdzMDMyVi9XQWo5ZmZLcDNxclZSMUtFd1hBR3Z3OU1wQ3FnYmJ4?=
 =?utf-8?B?d29vdzNiNHJYN2hiNytyL2NxNVBPRUFRS1RNM29KT0xxRG5YL0dVRFhBM0dT?=
 =?utf-8?B?U3N2NlUzVURjUzJXZVJUSEtkVzNKQXlPT0NtUEZLMEROcVdHS2s5UFdqdmxE?=
 =?utf-8?B?OVVrUGRaaDVTck1vT1doYm05S0Rmc0xUdzVZUW56Qi9WUG1UWG95am5LWlI0?=
 =?utf-8?B?VEJlb3JJNmlRSlZYc3d1U2ZENVJwYkp2OE9UcGFJQWhNV1RHMmtweThSSW9z?=
 =?utf-8?B?QUFVQVIvdVU1elJsNmsxakVmUFhWbjdva3dHUzV2SWs2L3J1azhUNWl0L1pk?=
 =?utf-8?B?OGFiRzVELzNXU3BZMFByQThGbnNYRkxKdFdVUXptZW8rbkZEQlBLamswUFll?=
 =?utf-8?B?MEpacnRFQm9oVnNjRjgyNGxPV3JIbEtnckY0dEMvN1pPOXlpT3NzNFlxN3gz?=
 =?utf-8?B?SXpVUHlJZVBKUlRYQTdKV3BtMUFGc0dYL3VLR0RiNE1MM1pGandPN250aVhW?=
 =?utf-8?B?UnUwSnFnK3RpRFZMUVBWLzBTZ1pPZUhhQ3RSY1QrRC9KNy9maDlEK0Z5a0E2?=
 =?utf-8?B?eHNmUEtHRm5HZlpVUUIyYVFtd3VVdDRjVTBFT3VJRktBNzdTbHAzRzB5ckJ4?=
 =?utf-8?B?eGxoazBKb3BhTVp2SUU1MmkrbERCeHdZSG14VjByQ3FJS3M1eXJNeHovalJY?=
 =?utf-8?B?MWFVT2xTb3prcDlKZk9Wam1GZ0pISGVGQjJOZnZsZFRKRndVQXAvUFd6Y1o3?=
 =?utf-8?B?VThtcTdLWXRRMTJtVjJZUUI3RHFsZm1lNGRUbGpGV0lWN0hjWDNFY0NMY2Jv?=
 =?utf-8?B?YVFUenkzamlKSTFGRkJyL09xQk9qajJydkYvL0s4LzJhaGxPY3E4VHp6MFUr?=
 =?utf-8?B?VnpHOG1scHlUT0lTelhJU0UyN3dmbWN5bjF6bndlNDdUbmIyYnIzSTZSUzFz?=
 =?utf-8?B?dGlwUGRDbFB1SUVKcDBFQXlxcVNiMW1VMkhHZ2NPWkIyTjZ3bHJpNE8wQlJw?=
 =?utf-8?B?WTdicmxhOTVocGhpV3Irc1dtSXV6STlodUxYVEZGbXRQYnpFeVVkU2tQdUQ2?=
 =?utf-8?B?Wm9HRFBITmZRYzVHOUpuK0lmeHBUMzJVcUIzajMrbW8vZitLeEwvTUdvVEV0?=
 =?utf-8?B?VWpONnQwa2NSREdWZ25DOTExQ1dxU0pHT0pSSVhVdS8rR2NJbUU2SkI4Y0Jm?=
 =?utf-8?B?cmF2c1JaWGFLT0F1YkJOSy83bG1iY3RtZ2lsUUdRbmJyZTRXWGFrUzlYV2tQ?=
 =?utf-8?B?U0VyZE9KUXJldUtRSnlkQTNIMFVDWDFPRHFIU2djcFE1VTFEc0h2SEFCVEtY?=
 =?utf-8?B?L2R2bTlkS2k4RkRUbjBiblNHaDRvKzl3aWM5V3VkVDJuTUFnNkY5M1JoZFpk?=
 =?utf-8?B?UkdVdXFxME4rS1FTSGVmVDYvWXQ3REFyQ3dwaGFaMUVmbjI1anRwdz09?=
X-OriginatorOrg: garyguo.net
X-MS-Exchange-CrossTenant-Network-Message-Id: 6bfbbee8-75c2-4618-b108-08df518aa70f
X-MS-Exchange-CrossTenant-AuthSource: CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 22:13:26.1013
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bbc898ad-b10f-4e10-8552-d9377b823d45
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: nTy4luksecIOhb4DKa+omlbYtfGAtEUUypztaPG5sKpFTMFCS/MTjVjgZ2QxgJQjLQjU2mXnrciMjPuESYTb+w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LOYP265MB2048

On Thu Dec 3, 2026 at 9:50 PM GMT, Danilo Krummrich wrote:
> Expand the MM module documentation on locking and DMA fence signalling.
>=20
> Suggested-by: Alexandre Courbot <acourbot@nvidia.com>
> Link: https://lore.kernel.org/all/DN6H2GAT9F0Y.2ZZRVU8FZCYZB@nvidia.com/
> Signed-off-by: Danilo Krummrich <dakr@kernel.org>

Reviewed-by: Gary Guo <gary@garyguo.net>

> ---
>  drivers/gpu/nova-core/mm.rs     | 25 +++++++++++++++++++++++--
>  drivers/gpu/nova-core/mm/tlb.rs |  8 ++++----
>  2 files changed, 27 insertions(+), 6 deletions(-)

