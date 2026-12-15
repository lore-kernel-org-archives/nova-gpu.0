Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.56
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797317058;
	b=Z9sk5kaFVEmFJQcKUGHTVoDqyHSG3Cnao0Doau7FEqaHcdEhW8ssuAdD6GPNHc3JBR2N
	 1rbz+yRa8Wkc0aH4ttvaP13K0SuRjLkF72juKey4DjMqKqaqtkTkwpXwrIi6QLLPndGQZ
	 Dg1fIkFm0YL+1b1vmDsLIBxsj89HZAe6J8hOvaf5XOy37zy/ApI4ThfYavdyem1I9QOEf
	 BDME5X/2cnvSjGbbKeNi6yia3wOy/RWPI7ibd23ZTT1hXDhQvZ1d1qBRhe+YIlj9UJ7H1
	 UwpsdikxoKn8DjObdY2DKEb2TMwUTMGOBR97+8T3OWdKQT9LPFWSxG8GZjoBt2MMyAQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797317058;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:Cc:Subject:
	 From:To:X-Mailer:References:In-Reply-To:X-ClientProxiedBy:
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
	bh=scNrfY9RWC/2Dq6B96Gs+W/D5sJpZ6+mhndAeCFQaSc=;
	b=NEiMzcbn1s8R81flVXY9xmIyzeg2hW+5UrylA4J1gkQMBawjLm4EJFBps/mWH+DVzoT+
	 xP6wwOyCD4/IL8WVZa8hd8UaQcAvha8fctMaxKSqG1NRgZBe3Ww9UBbmaTVq2pIbMQtAN
	 XgmVJbICAS0j3FBL+grAGBglnJlIOraZf4lR6n13V4n6UCURKRLjeBwTqI4maYQVfvAlZ
	 G5NVaKm6CCjqNemfiB0TksGs0hiljZqKIaLM5+X9E5YA+ynJ8ixWBk3/ohINJHGKiPSXy
	 W1C3R812AdnMT4rN5iuUNa/i7l5RIRW1/zSy6cfEoK9VaUbaCuCJ2rqBDXMLuV5WW2g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=OmJRKbhD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.56
Received: from CO1PR03CU002.outbound.protection.outlook.com (mail-westus2azon11010056.outbound.protection.outlook.com [52.101.46.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87B0A606A33C
	for <nova-gpu@lists.linux.dev>; Tue, 15 Dec 2026 06:44:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87B0A606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=OmJRKbhD
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vbdKSJw2wRlnqySfH+oy/7Ijf/OZkFMi6FSricYsAdX97yodFVDDbadiQvNENn6bfx3228Fst4J8jtpKmiGJHbiAkBJRb+upKrqCbzSr55ylskfCjWV8vXx180pxJyr7YQWKZDuQvFHVPpf6gSuaDGj+OMkm1hTiH+MFLVd5ZUVRoFmjoEP+PP1EcLys+R7Gha/6oNioSP/j1A7/tZWJ79CxY5Asqpol/aK9WJ9bgVifh43MPgbThMWS64AjJT+gCeWKG/xz5nvjgXX1hAsN7NzQABlLNGd2969Ed3vRKeqe+Dd+LeNMCDjU/SclOObZ/ULzNhUuiPHa1XY7BeBa3w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=scNrfY9RWC/2Dq6B96Gs+W/D5sJpZ6+mhndAeCFQaSc=;
 b=fIqqnHcNmq95UQjyD5SrqrxAp/MEBHCrZ9FnMF1C3qYcWoFVVmX833yiJMKqz6avqeIOegbfNGugEKEUHP6OTXdFOfS5Xa0ufTCN5131yiSGVFc1TSpSRQIgIml+7zapNN2JcBvLKuTPIVZZYJujRdblPPi5neNkGcB3Kgc00nuSEzr+/Ry+xVCxsAdli0kAViTQFvfbffrRT3AZA1xUsLCBuvTSVXXynKby0nfBCaGZRK7iuYs67kvrbOD05BqUzympiyU9rrG0ZDXBFkyU/hhJV6JuiqmktvGMAjej9+oNKNX+DVAnsBSs37SpomG+odfFEgZCyOzzMnBSSJc4jw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=scNrfY9RWC/2Dq6B96Gs+W/D5sJpZ6+mhndAeCFQaSc=;
 b=OmJRKbhDQk8oumhUF/3OTzEKctDDjBfbgBcWB1Z4FQ7gkEURiLLLrpL4A+AtyqkdPoGLEvDlpk9QHHEYv2VSuj3/X1TKb4CxNeuNmwaQo8ahJoIBEyHwhN3Rj8cQU3eer2knpOs/7nwLrb5dBWeYFzy5Bu89B0XZyCB+aTtoRmytAkivtJN4PxdoiqpHrH+kpN9vdXaeYRKPsb/sOsd+AkjFSYocR6LHic/6mX+gi9xjGCSDMmIGYkBGCsKe2yCNB3H+CX3L/BYkHCNeUileysHpUdNr9I4xkVdqDF2ZFbybtvVgwnNl/iU9zebpKZLgDL6Uqa4Qy2PoxZgCInYiTw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from DS0PR12MB9322.namprd12.prod.outlook.com (2603:10b6:8:1bd::14)
 by PH7PR12MB7892.namprd12.prod.outlook.com (2603:10b6:510:27e::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Tue, 15 Dec
 2026 06:44:13 +0000
Received: from DS0PR12MB9322.namprd12.prod.outlook.com
 ([fe80::92a8:28c9:d1f3:babd]) by DS0PR12MB9322.namprd12.prod.outlook.com
 ([fe80::92a8:28c9:d1f3:babd%2]) with mapi id 15.21.0688.013; Tue, 15 Dec 2026
 06:44:13 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 15 Dec 2026 15:44:09 +0900
Message-Id: <DNL3PXQUYVS7.1UDKB8JG3ELXQ@nvidia.com>
Cc: <airlied@gmail.com>, <simona@ffwll.ch>, <ojeda@kernel.org>,
 <alex.gaynor@gmail.com>, <boqun.feng@gmail.com>, <gary@garyguo.net>,
 <bjorn3_gh@protonmail.com>, <lossin@kernel.org>, <a.hindborg@kernel.org>,
 <aliceryhl@google.com>, <tmgross@umich.edu>, <jhubbard@nvidia.com>,
 <ecourtney@nvidia.com>, <apopple@nvidia.com>, <nova-gpu@lists.linux.dev>,
 <linux-kernel@vger.kernel.org>, <zhiwang@kernel.org>
Subject: Re: [PATCH] gpu: nova-core: gsp: add missing parameters to GSP_INIT
From: "Eliot Courtney" <ecourtney@nvidia.com>
To: "Zhi Wang" <zhiw@nvidia.com>, <dakr@kernel.org>, <acourbot@nvidia.com>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261214192853.2694035-1-zhiw@nvidia.com>
In-Reply-To: <20261214192853.2694035-1-zhiw@nvidia.com>
X-ClientProxiedBy: TYCPR01CA0167.jpnprd01.prod.outlook.com
 (2603:1096:400:2b2::7) To DS0PR12MB9322.namprd12.prod.outlook.com
 (2603:10b6:8:1bd::14)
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
X-MS-TrafficTypeDiagnostic: DS0PR12MB9322:EE_|PH7PR12MB7892:EE_
X-MS-Office365-Filtering-Correlation-Id: e810a693-affc-438a-6ca7-08df5a76d49a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|10070799003|7416014|376014|22082099003|18002099003|10067099003|261026140227099003|261021121427099003|261022105027099003|261102123227099003|261009223027099003|261026121527099003|261028144727099003|6133799003|56012099006|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info:
	ThxQO9iSHEpTu8orQH7xUgfa0E09uD+knQbG9yFGgGGz1WPu5Dacsk3hx4aNSMEHLfScBUvPSXYVHqHnt/MHcuoMGtQgjzT22a+h8PBhqaBE50jDvdHEL4dcfDWslENyYGleOjhXcSSmMtV9hnRAklwe9tuDZtYXfQnYHonme8ZrYNHZluTLqQSFgmbc/5/ySTdtSSdKlyJCemQHuT8wmMm4Xp6oJIhe53vWh6F00eqrNHmQm+9kFiHAM21ULWtZ9dyaRd1cnqM9R239kg/l4PV0c/aY9ohW6AMe9KOyYfVI2TWUPIgZepqQjEgvfnmUI1g2CrncmqX3Z70iaVcmHdfo0/6dI5TdKWIZ/43uIB2y4h66k2Kwaji68YiVAtH+5iwIEVJf6OteURCObyNplO9KvNnjG07QhwVYEGwsKedc/MqKa/fXmnOMkm4imKOEl+DIR3ib5+F7LdRMrUzmmb0FvpXAhETLOFhlr/9Ue0z/1y79bwV48wAFsLXfw/Fuam9Q1fEY8GsrH3sdOGL+QhQCIVVf2iP9YJSy9Z9fOjq6xs8jAYmgFNskgLEe0tUcNmbyi22oWaXvd4B1+669/FlVoDb/7iZbrD4oHAeA0JzP1b2K8cKNhyfi04dTcWnALv/AC3pBw6eMEsGGVYDlXBLl8TUyQtKrOeUo1DH+MtY=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS0PR12MB9322.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(10070799003)(7416014)(376014)(22082099003)(18002099003)(10067099003)(261026140227099003)(261021121427099003)(261022105027099003)(261102123227099003)(261009223027099003)(261026121527099003)(261028144727099003)(6133799003)(56012099006)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?ZG9JMElKcjQvc1NoaGdjVm9xU0ZvdGN1VXpCMFRNcmhuNHA0Q2xpQWxNdWwv?=
 =?utf-8?B?K05IRmViaVZrNU9qQndZRklwNGViSmd2bENSajhjNzJ5QnllRjVxMjFBYmNF?=
 =?utf-8?B?ZGdDT0JoZmJrRDdDSXVxdFcxcFVsM3Q0R3dWcU03dUNCN2NJazZ2L1dUZlc2?=
 =?utf-8?B?NmtndE5LVUhheGVaMitmbENWdFNxNmxuWXVsWUZRVkFJYldQdVlISUpCK2gr?=
 =?utf-8?B?Um13Q2VGNy9YYlRHZ2NLdExZTkN5WG1oOExTVFQ2SDRXRlAwNW03ZG1qYVZs?=
 =?utf-8?B?WFBySFVSWitadDR0RU55ektCZEZrQ2pUc0pTeDZyclJlVTJNT3N1eFlEMDhV?=
 =?utf-8?B?ZkZNMzBTanJVZ0JsZEVROFU1aWErK0c5OHc2cW1Hb0cwRVh3SklCcHZVWmtu?=
 =?utf-8?B?eVFDTnk2SUV1RmZqYUtsa3BIaW5hc3NKYU9Lb3NLdWFkTDRYMk80RGsxb3FQ?=
 =?utf-8?B?OHlnb0x3Uy96U3NhRXQxaFNhL2tUMWVhelhUMnBBY1pKLytEZEp0eVY0NHlE?=
 =?utf-8?B?N3IvSk9qb2Zpd3A3Y1ptQ0F5RGJaK1pxZ3JaR1RRYmNjV2VVb3pUKzNzang4?=
 =?utf-8?B?L0hkRVlQWDdmMVlLbS9UMU9iNzN5dVdCNkRoZGt0a0VoTitDdHRjUEZMMWFu?=
 =?utf-8?B?UVJaNUwvL0ZsTnZ0TGVBcUEvUTN5SStDRkRVK2RKYnFTZ3YxTm9iWnhkWHpQ?=
 =?utf-8?B?VDBFcGFibnk4UlNVK1dXTWFFbG9OOHQ2NU9KSnB4Q3hvMDQxS1NXUWFZNmhB?=
 =?utf-8?B?cHRNNUxPSzVid0xhMVJYSTd5Q2ZtT3ljMWJlRkJaTHE1aDZLNlN2dDdSOXdY?=
 =?utf-8?B?Tk1IM0hKc3JoUXdscjlkTXpScU9LeFVXRWdic29jVElpMVZ1cWFUN21uZCs4?=
 =?utf-8?B?WXJoZlZxenA5ZEVYdEJ2clEyd1lOOFd4VVJoZlNiQWIwUXArUy83SUU1N3Ez?=
 =?utf-8?B?Q3BGK1BzcmkwSkxYSVB6U0d6N01qRllGbzgydUpKRDRLZEtwTGdqVVZKVkhU?=
 =?utf-8?B?L2xOZkJpMG5QZm5LbjJpejl0TzdYc2FvMTFsYXk1SXdFZkFhcEM3YjNhUldW?=
 =?utf-8?B?T1c3YjFLTmdQcXBpeFZtUTNKR3ZGR3o5WW5nV2NldUxDbzRUVDdUM1VhcW4y?=
 =?utf-8?B?UnJtV2Ntb3RkSHh2MGxqM3lCU2lBZHd4MEQ2cTNPS0lvdHZuQ0NUTnZra0tW?=
 =?utf-8?B?N0Rab1lCSUVLL0toSTJ5QTVZTkxGN1phdHBUcGoxOWxXeGlvNGxGalFra3Bm?=
 =?utf-8?B?SmNDcS9TUFJ3VXpNSThiWFJacFcyZWRLT3A0RE00YjBCMEg3Y3FvTEI2Sk1y?=
 =?utf-8?B?Q244bVlScnRUcnA4TjlycEZTYnVOQ0dMbGxuUkQ5cXNMazlRNCt4U3MyWkNq?=
 =?utf-8?B?aUl4NmFxVmxVUkxvVlVxLzR2YWZETjkyRTlGZUNTUHZEQ2NZdHJJcWpZUGFx?=
 =?utf-8?B?dkI0Tmc4NU14ditkd3NxbmhkOXlDMFc0YlpDbktSQVUrRXNXL0ZqYU5tTDZC?=
 =?utf-8?B?T29hWTREdGszbE1zelIzcTZmYzhLdk5BTlJPSVhZbVN0dTRsOXRVdFN4M252?=
 =?utf-8?B?eVNBaGxmQlhEQk1QMVUxQW9aZGVibHNiaWNVUi9DbFQ5LzVpdm42Y0FYWWNT?=
 =?utf-8?B?YlNOWXEraVdDRlIvQmswbUJuWnBNeFRWRWRpcHEzVFNUWW05UzZkZGYzSlNP?=
 =?utf-8?B?eUl4ZkhtT0VPUVYrRkdFUzZiQ0cwd0JpVHpGVkE4OFdGS01OdTdIbmN1dnVG?=
 =?utf-8?B?TFRwYlo0VGlHVVpCcFFYZ2d2SktOdDRYcnVQcHh3NFUyRVpBWkg4K3pHZERO?=
 =?utf-8?B?ZFpkaGpoZk1Md2tmQ1RrbWUvMkIvWTRzWWxjMlY1c3oxTjV4bTF6azJLZGlZ?=
 =?utf-8?B?czJwaVhBdWh0SkJqZlRCaVpRV25lbzFQa05TTGFBdHpSb2g4SE1JSUdDK00v?=
 =?utf-8?B?QlRpc0JiR2V5QnFYY2VvL2VDUkpMd2VkbHBrQXJ5TUFHeEFGckE5SnFISTBh?=
 =?utf-8?B?RzhuajBtV2VGOFU4VUxScWpnN1pHQlJCYzZ5aitzcStEOHlYZDFSdkwyUnNI?=
 =?utf-8?B?QmRyV1hsRTFhQ25FcS9vUGgvak91VHVTa2NGK1dsUnMxNlJSYUxlZEVWTEJx?=
 =?utf-8?B?RldoN3l2ZDNlOUsza2QxNVpPZ2VvOVRpZ0cvRlgxaW1pdHNVRFNNVjVoRCtr?=
 =?utf-8?B?WWRKTXBLWXM5dnBoZ2tackVjL0xVTGs2Y1EzNjZCa2VMRFd4cUQ0cENHMWQv?=
 =?utf-8?B?VmhETDBJWDMwZ2Qva3VFK05KRGJmbFFoVGdwWEt0THo2UURuellVSWRNUWVZ?=
 =?utf-8?B?cW14OWFISlpkWVJaeHdnQUIvQjh0eFNTQkxOeUlSc2lha3RQZGZNY1Z4WXR4?=
 =?utf-8?Q?OR/v1upNpJ7dUiSzUWeIcAO1ODgur90qN48+4xylmOGqZ?=
X-MS-Exchange-AntiSpam-MessageData-1: nsdZIkvG0IVWPQ==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e810a693-affc-438a-6ca7-08df5a76d49a
X-MS-Exchange-CrossTenant-AuthSource: DS0PR12MB9322.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 06:44:13.2152
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: lEzQhFNpR+7jbALoFHJcHknNHxGHHTUDNnhd6HizZA0PBi4lT9p39CvJqQL87rObwTG/drzHMpdb7eP8jNdybw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB7892

On Tue Dec 15, 2026 at 4:28 AM JST, Zhi Wang wrote:
> The r000 GSP_INIT request omits several parameters previously sent
> in the r570 system information RPC.
>
> GSP-RM uses the host physical addresses of the GPU apertures to
> identify CPU-only mappings in memory lists. BAR0 and BAR1 matches
> are marked as register and framebuffer mappings, respectively.
> If the BAR2 address is missing, GSP-RM falls back to BAR0 + 0x700000
> (PRAMIN) for the instance-memory physical base.
>
> GSP-RM uses MAX_USER_VA when sign-extending non-replayable MMU fault
> addresses and fault addresses read from registers.
>
> Restore these five parameters in GSP_INIT to match OpenRM.
>
> Tested on TU102 (TITAN RTX) and GB206 (GeForce RTX 5060 Ti).
>
> Signed-off-by: Zhi Wang <zhiw@nvidia.com>
> ---
>  drivers/gpu/nova-core/driver.rs          |  8 ++++++++
>  drivers/gpu/nova-core/gsp/fw/commands.rs | 16 ++++++++++++++++
>  2 files changed, 24 insertions(+)
>
> diff --git a/drivers/gpu/nova-core/driver.rs b/drivers/gpu/nova-core/driv=
er.rs
> index 6b99e88e2090..8afe4e4fede6 100644
> --- a/drivers/gpu/nova-core/driver.rs
> +++ b/drivers/gpu/nova-core/driver.rs
> @@ -82,6 +82,14 @@ pub(crate) fn bar1_resource_index(pdev: &pci::Device<B=
ound>) -> Result<u32> {
>      }
>  }
> =20
> +/// Returns the Linux PCI resource index that holds BAR2 for an NVIDIA G=
PU.
> +///
> +/// Assumes the native GPU layout with 64-bit BAR1 and BAR2, so BAR2 fol=
lows the two PCI
> +/// resource slots occupied by BAR1. A vGPU guest can expose 32-bit BARs=
.
> +pub(crate) fn bar2_resource_index(pdev: &pci::Device<Bound>) -> Result<u=
32> {
> +    Ok(bar1_resource_index(pdev)? + 2)
> +}

This overlaps with [1].

[1]: https://lore.kernel.org/r/20261214-b4-r000-preqs-v1-1-0083b9985784@nvi=
dia.com

> +
>  kernel::pci_device_table!(
>      PCI_TABLE,
>      <NovaCoreDriver as pci::Driver>::IdInfo,
> diff --git a/drivers/gpu/nova-core/gsp/fw/commands.rs b/drivers/gpu/nova-=
core/gsp/fw/commands.rs
> index 850559576f85..743b00ebeab7 100644
> --- a/drivers/gpu/nova-core/gsp/fw/commands.rs
> +++ b/drivers/gpu/nova-core/gsp/fw/commands.rs
> @@ -16,6 +16,10 @@
>  };
> =20
>  use crate::{
> +    driver::{
> +        bar1_resource_index,
> +        bar2_resource_index, //
> +    },
>      gsp::{
>          commands::GspStaticInfo,
>          nvkv::{
> @@ -206,7 +210,12 @@ pub(crate) struct GspInitRequest {
>          pci_config_mirror_base: Key<u32, 0x0010>,
>          pci_config_mirror_size: Key<u32, 0x0011>,
>          host_arch: Key<HostArch, 0x0070, u32>,
> +        gpu_phys_addr: Key<u64, 0x1010>,
> +        gpu_phys_fb_addr: Key<u64, 0x1011>,
> +        gpu_phys_inst_addr: Key<u64, 0x1012>,
> +        gpu_phys_io_addr: Key<u64, 0x1013>,
>          bus_device_func: Key<u64, 0x1020>,
> +        max_user_va: Key<u64, 0x1032>,

These are added in Alex's latest r000 posting [2] btw. As Timur said, it
doesn't appear necessary for boot to succeed. Please check my comment on
`max_user_va` / TASK_SIZE [3], curious what you reckon.

[2]: https://lore.kernel.org/r/20261211-b4-r000-switch-v2-3-0b869dcbefec@nv=
idia.com
[3]: https://lore.kernel.org/r/DNKF2NMMQN5G.Y8YU6TIZ6R4F@nvidia.com
