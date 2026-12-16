Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.35
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797387922;
	b=j0gTrYJsXVRQHPqaYBnMnlOMC8p21i46KOYyIim5JnBCt4LICoJmNd4CLow/de4bIvJt
	 X28AbHJ0XkOh3Vtmxa6IrS2McZUn1EuKx8bhoFI6drCoM3hjlAdaK3KRpMEbwz433EC/f
	 v3W9z/L6wMf9XwHmCNkmSkKACEfPRvwqqkXObZxBgEJwWc64OMVxWdgVs+zezeuaT1znS
	 tZnbKvq9PrA8oR+awjvFoo38ttDf5y6lDViWs5H28SbaoJZZacRQsnx9HqFLZM6xfghK1
	 b4XVxAH9hGOGuP9jgaX3haGQxU2c+azzwrrjpM6JVQUeyMV4tXXENKnk5pQiUUFDWsg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797387922;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:Subject:From:
	 To:Cc:References:In-Reply-To:X-ClientProxiedBy:MIME-Version:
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
	bh=1OvaZ2kezxdyyj6pAqVOwSYvh0DfzSMYlANtmT9R4Jo=;
	b=MdqybXE590LmpRgkJH827+a0iNh0cQ+/fFyrutZnNbLlegT3XT9r3M/qJovcfeJI06OO
	 Yv0szUGcILm4MYPenfMiO2m3wLThJi6r+GioTSm9YGA+03Vngs2i/ybhhNswp4bbtrJIo
	 8FZRDb5BNzqHFW3Yokl/eIPIK/Po2Ujyb4WD5tOPwJs0dwoIOT4FUTIvdnkwARV4zgReq
	 EebH9Rq2oD8ef2WZjmuhpr4dYy+tK5p56Xidt5PD0ijz7FchsERp3InPETECG0LC/pv8i
	 BJHW5efk/wRPO0OxbWX/ChQzMJvsY7gXOU2G8kRF2po69q2EWEsRRPqfdJPhDvw/MZw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=DXd9z0To;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.35
Received: from SN4PR0501CU005.outbound.protection.outlook.com (mail-southcentralusazon11011035.outbound.protection.outlook.com [40.93.194.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1343606A337
	for <nova-gpu@lists.linux.dev>; Wed, 16 Dec 2026 02:25:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1343606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=DXd9z0To
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Z8xAUClG+1nlc2X9i2jZ0670hN35ojXjE5VmvdJLlbmd6AEzyyq9WIbx+xMTckfoz63fD2inG40mGfPDZzxDIb1+hNBu1ErhE8wE/Z15MP0y0Dw5gxMsYDngiH9eAU9i8WzhlCtL+fgjd6JezgOWrfa47a68yaVRDCWfaNj4oKM9L3q+ABpRQa45mnJIBh11G8yFN1ysV6oazzOlREHVyvywPCeCi+fgeunNwmbyrB1CWsTKFbhHTuMBowec/AtkHu+HuWvtaGIiKLves83kgS2EIFGDiOlNBSYqgCV0a9evBg9ykqZ0vnCRoIPnre5ts79uPAXQ3eyWqUUBDDdapQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=1OvaZ2kezxdyyj6pAqVOwSYvh0DfzSMYlANtmT9R4Jo=;
 b=df+tJzdoVUfrhIZuhOCKey6JUjgY0WIdyIzldeWRLlTSKlCHiwWtFB3zvH5hdLzX1d79UxOpyNYtr2fHGbCPfWY+j6q8Xz2+3y3O4Uy6G90OD5/BKVX/ndPYVF9bw+ffiYq6cKfSiUEAM09Gfc1jub6aPRBSZSSRPoXESpj/GtRyiQnwe5Fb64EDxHEWpIpPF2et/IW1Is4aICmLaer+LHJOoFNzP7Bxo3zvPE9+8WODQlaSin/TI8nQkuoWcWlShOLpdoOGYt/26+N2WiGnzDK98oX6zgZCjUe/a0V5MZclizNNyee/VLyNC9L9PCfD6PzsBiuEMsjr8ov1S+tW6w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=1OvaZ2kezxdyyj6pAqVOwSYvh0DfzSMYlANtmT9R4Jo=;
 b=DXd9z0TobtqYm9JS9KWjdVH/rQ4caWAC31Et/+Z5U1+aQUcQEQpN0aH/e7NXk0HVO657dkrhCKIZD4zAlRK0iJVGj2eNVtE7AFmR+WGhZbH8jAOjd+k0r37HBmsEQlSwjduseCJMFi+ySLI2xDl7Dep+0t3MYJaVmeFA07jYRPdzOtM7afc2q4o6cdf5H3zsUmlaLY0+cvz5pP5rPrp3adhP9fKEyx75O0ZYe5wwvfkKP2x1mo4Y9SRnG6tzHjbcER8pkZbWZFvN/rbS/59HnHDMjppF57yry7L/N2KxzgbkQHNCq/OvleQz8tAUbXuPl1W9I1J48M6o1h+FRwRhzQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from MW4PR12MB6873.namprd12.prod.outlook.com (2603:10b6:303:20c::17)
 by DS0PR12MB8069.namprd12.prod.outlook.com (2603:10b6:8:f0::7) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.9; Wed, 16 Dec 2026 02:25:14 +0000
Received: from MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1]) by MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1%5]) with mapi id 15.21.0709.015; Wed, 16 Dec 2026
 02:25:13 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Wed, 16 Dec 2026 11:25:10 +0900
Message-Id: <DNLSU794ZD3Z.1WY1IRYQ0C0EW@nvidia.com>
Subject: Re: [PATCH] gpu: nova-core: gsp: add missing parameters to GSP_INIT
From: "Alexandre Courbot" <acourbot@nvidia.com>
To: "Eliot Courtney" <ecourtney@nvidia.com>
Cc: "Zhi Wang" <zhiw@nvidia.com>, <dakr@kernel.org>, <airlied@gmail.com>,
 <simona@ffwll.ch>, <ojeda@kernel.org>, <alex.gaynor@gmail.com>,
 <boqun.feng@gmail.com>, <gary@garyguo.net>, <bjorn3_gh@protonmail.com>,
 <lossin@kernel.org>, <a.hindborg@kernel.org>, <aliceryhl@google.com>,
 <tmgross@umich.edu>, <jhubbard@nvidia.com>, <apopple@nvidia.com>,
 <nova-gpu@lists.linux.dev>, <linux-kernel@vger.kernel.org>,
 <zhiwang@kernel.org>
References: <20261214192853.2694035-1-zhiw@nvidia.com>
 <DNL3PXQUYVS7.1UDKB8JG3ELXQ@nvidia.com>
In-Reply-To: <DNL3PXQUYVS7.1UDKB8JG3ELXQ@nvidia.com>
X-ClientProxiedBy: TYWPR01CA0037.jpnprd01.prod.outlook.com
 (2603:1096:400:17f::6) To MW4PR12MB6873.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MW4PR12MB6873:EE_|DS0PR12MB8069:EE_
X-MS-Office365-Filtering-Correlation-Id: 6a82052c-fad5-465d-0e33-08df5b1bd0cb
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|10070799003|23010399003|366016|1800799024|376014|7416014|56012099006|11063799006|4143699003|6133799003|3023799007|22082099003|18002099003|261022075727099003|261026121527099003|261021121427099003|261102123227099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	kYB5CZpyqpA+CIzydgXZH8nw7NC2VwKK3y3KcrmNxVmQQj19EKRVXWuAzVi1rC+jTNq+MoJnmIQUY0idMeGJ5jV7lIhU3Dmm/yvHTjXHLro9RobIqZGMRvYLM1byKmDfbZ0J0ssb1mzw2i1ZFc+TCjRXPnJlvOJXlCxaWn/gHtKzC41SOvbXKeS5j91Zx0n0NR0ILXrvUjy74nYCzZYzb1c/BNmlWOd8GzFWAhQgzzrd81U6x8+kC+zw3ozgvCczVLAi17Gucll30dyqCMvIJRXl1lOuAQflJUoINiKGTMDAGfZcB4hCNvUGSwlwGzLj+CC/2+9gn43QsxYDK/6I+u4FrXUWRDVhk4fcsqW3mWHt+t1qiXZuInVk1XRxx6El0F9lNSlRRDvXcbKPjthTjGBkVubKD0uz5yP6vZoB/hy1drFpTl0v/VrDvp4bM/rRJEuAkmonWcVRMWWJcfNjPFpEq4eMmjV0hfmkoXcBPv1XGT83pDPLtysXbG4P8HpCMhQCzwrxs2W5eLb8CUEDFU2fhXAIb8CJsoFuyhgyKxzhbxZGT39916JhS/w6YV7djMBk19AkKg4XkH40d5HUVXEz3aqvYiGsdH/gvyic5t/Ko3IC4P13rGymI57wa5cxfhVwYoTPcxaCOdLSt0YTqsUVwV3kwug3FCUB56uP9zM=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MW4PR12MB6873.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(10070799003)(23010399003)(366016)(1800799024)(376014)(7416014)(56012099006)(11063799006)(4143699003)(6133799003)(3023799007)(22082099003)(18002099003)(261022075727099003)(261026121527099003)(261021121427099003)(261102123227099003)(261009223027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?TEh3bStxUVM5ZmNJR21yZklwTEZNVnIrcGxDckdURTk5VkRhL2RPK3lEL1lN?=
 =?utf-8?B?Ny9nMllHek9KLzQwKzZ2UlVFSVViZVhXSjlnOEk5QzUvMFJXT2FLMmRMenF2?=
 =?utf-8?B?NnF1YnVnT3QwelYrRyt1dThtdFpiRmp1QTFxdDVsc2ZvQStsT1A5SENORWty?=
 =?utf-8?B?TGtDR3V4MVozangyZEp5T09mQi9LaCt3L2YrdTFISjk4Q3ZYTTBaUW51UHFN?=
 =?utf-8?B?RzVwb1VCbmUxajU5R2lwZlNnclIvNzRkTVdxcnRIdjc3d2RrU1AzUFpRY2p0?=
 =?utf-8?B?eHZ5K2RjR1hSMEp2bGM1anVLVXhMaFJvWTJ2N2Z1aXJGa01nc3pJdXIrSUxx?=
 =?utf-8?B?UThpSlF1blI4c0FMODg1cmhKQ2Z3RWdwY0JlMVgvRjB0b005VGFpdEszM0tI?=
 =?utf-8?B?cE51QlM3MmhOSUpLcEhwOXlUZEhCOUs2TTFGNEZJemRhNmxVeG9Ucmd5RDBF?=
 =?utf-8?B?V2JHMnVtVWRUSDhjM1dIY1RwUmtGTUpLUjg3d2w2UVlJcVFGVzR1b2QrWjg0?=
 =?utf-8?B?UFQ4QlUxSmpJckY0clh0SUhQcnlnMjZWa2xYRkVGOU16cFNoWVF4NHZxRTY0?=
 =?utf-8?B?K0lOQWtTbDkveWc5VlhMaDh5ejdDN0RIMFdmNjY2N1NHbUlueVFXSDNIbGc2?=
 =?utf-8?B?b0hMaWRSaGhsWWFqSHB3SDJ0azdiem1IMkxmNFNBTVRweTIzVDBwMEI3eTlT?=
 =?utf-8?B?VEhpQ09qbzRGTGUzZHpZRmx4VG94NDNOVzJsVmRvc1daYVdnbDZBZEt1blNB?=
 =?utf-8?B?RUYvZUZyRHB1enF2QVJvazQ4UlowYlFqSnI2KzZzOVNkRWFmQ1BMNlBIalRV?=
 =?utf-8?B?WWkxYk0wbmh2Qyt1ZUxtczFOVXk1L3cyejZnT3ZRMTRYN0dtVG4vZEFhdExa?=
 =?utf-8?B?bm84emZUMjAxbTdPTFNCVllKSWlpbUdSY2xmdlBLa2w4ZWovbnNSZS9iRUtC?=
 =?utf-8?B?SEhGSHFWQUgrU1F0ZG56ZUpvUHhOQmJYMjFUWlRYUlNNc21ORGtHaTEwVFJJ?=
 =?utf-8?B?YVlFRzBSN0pjZjZzSWhJSGRTL1RZL25QMnkrcU1qVlBCWm1WMExhdy9KSjNu?=
 =?utf-8?B?UE1ScTFyU3FtTG00Z1FsLzVMUWszbHVtYjZlWkxDcEpwNFNpeVhTallLWldu?=
 =?utf-8?B?SzZXYnBFVU00OUFLZXVsUTdDZ2h4WmgxU25nb3dWSC9DalhiZzkySTdneHNC?=
 =?utf-8?B?VFFESjBHdHZpSlJtQmkza0IyR0lmWTZ3TURJMTJkamFQR3UydjlHbXo0emZo?=
 =?utf-8?B?YzF3Ui9LUGJlbVRDTlB5ZWxpZm43V212L0MrWWJBVy9NbklMNGZqZUtwU3hm?=
 =?utf-8?B?VUVDV1FmeDFzOFpGbElGV2NlaGM0T0VxTStjSWpNcFUxbUtoTW9yeUF4Rncv?=
 =?utf-8?B?UTJuTFdMWEdyeHhUNWlnc2d1NCt4YnptcmhXVXU0YzRoNHJxYTdlQlZXUkZj?=
 =?utf-8?B?VHh3YXA2RVJzTzQvQjlyYUtmVlhHazF2SlpOdHNWek1BejVIa3lwVmx6dk04?=
 =?utf-8?B?YmJDUkc0ZCtUT29DNStrcXRXMDIwcUxsN0dudXAzWVpjL0l5ZFZGcUdLS0g1?=
 =?utf-8?B?U2trMFV4WTlLUGhFMDc4WGd5THJGMU5YcWcvQlhsS25jcElBMzdGVGNxUm1U?=
 =?utf-8?B?UzZxKytqeWsxVkVFVEdtdklsUzBvSmZKQUlUZVpoaTdraEVZMXpScXdlYU1p?=
 =?utf-8?B?ZGFsRGNYVkp6MDNCMkhxSXhlMWJlb00wcVowU1RvUnNzUmFvZ0RxWHhjNmJr?=
 =?utf-8?B?MDlZYlE2RzB4RS9JdE8wODd4cmczaGNza2FtbjNyRit3UTVlZm93MjVzelJl?=
 =?utf-8?B?VVUwQTRFQ3hXaTQ2aFZaQ2xUek9zZHlGNWkvcW5aZkF4U09RQWgwNzlBYTQ4?=
 =?utf-8?B?cnl2M1lWYVRQTC90NnRZTVBvWFFnZFhnZDkvT3ByTlJLSVZYVksxaC9XQ2x5?=
 =?utf-8?B?dkpQUFlFSFVOMVJrQmZOTUJEVlBCOUFxdWNLa0Zwd3hhLzUxdUlydkwxQTAx?=
 =?utf-8?B?NmNBOXJJQThXTG5ocmw0U3RNZlR0TXVLWVlzZGlyNHhkYzNTaXZEcFFKOHZ3?=
 =?utf-8?B?UEtHdVAxZTBXZUNtWmJySGUwMHlrYkNoakRZQXJFZ3lsVThkY0RWR20vK2pr?=
 =?utf-8?B?VUlmUkt3UmpKbmx6UFV0Z1FVSXhGays4UFdyMlM5U0N0bkRxMHJKSkZDZmU5?=
 =?utf-8?B?K1lXaU43dTFzSHZZL2lYMTZvR2xLczdqUlhqN3RIeFNzbzc5L3JJQytvU00v?=
 =?utf-8?B?TElqemI3dUNLdWM5MTNTZnlPQkprNlZlZG9wR3d0UEZvejBVcEwrTE9ydDZt?=
 =?utf-8?B?Q3o2a1VOaVRtOC9vTUdIV0dkcHVZSHZtK25iRnFMYm5YcnM4VUJWcUpMSzEv?=
 =?utf-8?Q?DOadeqySTAeJOHaJFOoAeIE9HrCxKxgnsR9D5pN+TxVsN?=
X-MS-Exchange-AntiSpam-MessageData-1: FKoujRlcbTUZyQ==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6a82052c-fad5-465d-0e33-08df5b1bd0cb
X-MS-Exchange-CrossTenant-AuthSource: MW4PR12MB6873.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 02:25:13.7626
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Tt4aHe16Kwv9h192yFztzU4r/+UBAdT+ieWilJ3GmUX1Vn4Y/ZxpbvxK0anu1obIns5xGO6lPL0YpWS7TDp7Ug==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB8069

On Tue Dec 15, 2026 at 3:44 PM JST, Eliot Courtney wrote:
> On Tue Dec 15, 2026 at 4:28 AM JST, Zhi Wang wrote:
>> The r000 GSP_INIT request omits several parameters previously sent
>> in the r570 system information RPC.
>>
>> GSP-RM uses the host physical addresses of the GPU apertures to
>> identify CPU-only mappings in memory lists. BAR0 and BAR1 matches
>> are marked as register and framebuffer mappings, respectively.
>> If the BAR2 address is missing, GSP-RM falls back to BAR0 + 0x700000
>> (PRAMIN) for the instance-memory physical base.
>>
>> GSP-RM uses MAX_USER_VA when sign-extending non-replayable MMU fault
>> addresses and fault addresses read from registers.
>>
>> Restore these five parameters in GSP_INIT to match OpenRM.
>>
>> Tested on TU102 (TITAN RTX) and GB206 (GeForce RTX 5060 Ti).
>>
>> Signed-off-by: Zhi Wang <zhiw@nvidia.com>
>> ---
>>  drivers/gpu/nova-core/driver.rs          |  8 ++++++++
>>  drivers/gpu/nova-core/gsp/fw/commands.rs | 16 ++++++++++++++++
>>  2 files changed, 24 insertions(+)
>>
>> diff --git a/drivers/gpu/nova-core/driver.rs b/drivers/gpu/nova-core/dri=
ver.rs
>> index 6b99e88e2090..8afe4e4fede6 100644
>> --- a/drivers/gpu/nova-core/driver.rs
>> +++ b/drivers/gpu/nova-core/driver.rs
>> @@ -82,6 +82,14 @@ pub(crate) fn bar1_resource_index(pdev: &pci::Device<=
Bound>) -> Result<u32> {
>>      }
>>  }
>> =20
>> +/// Returns the Linux PCI resource index that holds BAR2 for an NVIDIA =
GPU.
>> +///
>> +/// Assumes the native GPU layout with 64-bit BAR1 and BAR2, so BAR2 fo=
llows the two PCI
>> +/// resource slots occupied by BAR1. A vGPU guest can expose 32-bit BAR=
s.
>> +pub(crate) fn bar2_resource_index(pdev: &pci::Device<Bound>) -> Result<=
u32> {
>> +    Ok(bar1_resource_index(pdev)? + 2)
>> +}
>
> This overlaps with [1].
>
> [1]: https://lore.kernel.org/r/20261214-b4-r000-preqs-v1-1-0083b9985784@n=
vidia.com

Yup and it doubles-down on the poor pattern introduced by
`bar1_resource_index`. Actually after noticing that we can get rid of
this function and its horrendous slop doccomment, I am now very eager to
merge Eliot's patch quickly. :)
