Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.12
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797362579;
	b=yHZOgGTnBsKd3YopTX1dUSiV9M0wF96etmG0NVKnxbNRKmYTP+INhDdAZX89e1v+2PrJ
	 v1qqbb94Nyp9gSY6+/PkpQ5T+dYh92xOY+UHN0PFyxehTHptDz7yTelDfwIeCF54B4tTC
	 VdvQOFdghumZMfLiXfyr6inXb2LzrT0zsuaukbFubeU7zXpSbdwZfL6SDsFXVwUsAPerv
	 f/qOcoB9Ld/DViVrvu9o3rwfvdvs1049LWehQYB1sYLqnVxY7XlICIRhxqaArhAB7wU3V
	 z7fRzvlmN0Oh5cinb1+aiN5fIoHNPjZEbhJTa8WAQU7P7mohuIOkUR9kTHpzuhsV1Qw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797362579;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 user-agent:x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:Content-ID:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=htY6F99uuWEPZRe2156PvGdjGlntuv7U1djFYm7xRtk=;
	b=385ayfwDOmVyRzUlRCQ33kef9yO3L4eXxKbyUZx55R9hYA0J6R92jZqL5lnuAKMrLDjp
	 dzmObxU4WvGiyfsMizAbuNbRCDCrpQE7+0WuK6KcL+Y2hUp0u0hHtbQswCVOAg4ksbgaW
	 OAMVq0DcS7YbZCoEHX2lM4+EzihIJdpVGuKvxwKGmDvWO0fzaPoOV6in1mATzhXtSgqw7
	 POIa2FK6HlSfFEjc7xbDv3EwLl3GLG9hLj4oL8VHr67Cg8g/utTQYN3VBsuAGpZKyIFT+
	 aPEOJAfFJh8Xt+4kjaPTYX6c3lFaNydmxS3rcxjQK4XsnLJoJZanxTqvM9noGF+lOyA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=e4bS17uP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.12
Received: from MW6PR02CU001.outbound.protection.outlook.com (mail-westus2azon11012012.outbound.protection.outlook.com [52.101.48.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29EF9606A31D
	for <nova-gpu@lists.linux.dev>; Tue, 15 Dec 2026 19:22:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29EF9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=e4bS17uP
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=XEmjOwSffY+ZvURw+22atyRP0cIiA2m4Ju6OutZRMi7AGnRYFXNDf9DLrSGxQWoEB502v3nOil68R1Wg/hU++6baQqu3ISZhh6ek+FLGPcUe/TNwtyS1zj7LXqB2x0ihqaT9WaVk+QNDUItzQRR599AUVEO1FOMIT10EjKEHLkU5C2/BjpsA+1i8dSAZo8JEdr2SLJDfMzsrH5JEzT1MeuXDt6LrEAfSOji6kKvh2HAqrg8sPpp8zkl+go/+K39bjvkxwXpHj0gA81Y7Xa9UOLB+bJmVWHvAa8EyMZUOrUwC98tJF961O780PKeJRvsCOWHBmCPnsGidloTXu6wCiw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=htY6F99uuWEPZRe2156PvGdjGlntuv7U1djFYm7xRtk=;
 b=JAY1ljkGckCEMfl7b/lvm+ZqJudIc1m1LPZADHL22vm5qN/yTVKoyyG4ByMVqkJW5KufIURIjYyV25vlUvjcue7U170tRyLi7Cp4QOxSU+zxqQZ9ZSvjb29X6putAEqxIv5+SCsZdoG9QxuSaiD6oqSxiS/PevTVgGgLv8u4d78FWAtr4RFc5iQT49pIoqp/sDuWFKp88Z3FB/jjyc3Aa1/ChQdwESpY4f8TUpcWadthC70kroBbGbckrrX/X8xc0t1dytNlWtiMVqVS+3En9XCC+tt/7SkSivq8gCwj+KBrJ24Mem/vsKbzMQ8cPJgtmUiqe6ixlTrU38BCNyW5Kg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=htY6F99uuWEPZRe2156PvGdjGlntuv7U1djFYm7xRtk=;
 b=e4bS17uPFAyy4HBr398p0eDLWxc5aNoinnSrcy4yIFoG07lD9nPCS6Ub8tPksLXi6rrnjF70nWGCf/HESTSr43lpR6lKHbBOX+i+JuBvijGo2Vlzk2qQfKj2YsZzBQIStAFSxd6Sm4GtF3i+S4bBH20psG+xoSGghjOB7xCPmaKxtrQ4gZeFYF9nQkMQI6RifBKHImun/VX3WMV42J0xZ89iQ73PX47V9CzF44ns+xhucXO1FmRe1bicxvYAStnRBlU1+RWbv9IqxdKGKDl6uGMyvUyLD347BkMdYB9+vQT2jdqP1sQD/2hvg6pec6T3YUiSyokA6THUAuKOVsjnng==
Received: from MN6PR12MB8568.namprd12.prod.outlook.com (2603:10b6:208:471::19)
 by CHAPR12MB999250.namprd12.prod.outlook.com (2603:10b6:610:300::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Tue, 15 Dec
 2026 19:22:55 +0000
Received: from MN6PR12MB8568.namprd12.prod.outlook.com
 ([fe80::f13:fa29:e7b3:4d3a]) by MN6PR12MB8568.namprd12.prod.outlook.com
 ([fe80::f13:fa29:e7b3:4d3a%4]) with mapi id 15.21.0709.015; Tue, 15 Dec 2026
 19:22:55 +0000
From: Timur Tabi <ttabi@nvidia.com>
To: "dakr@kernel.org" <dakr@kernel.org>
CC: "nova-gpu@lists.linux.dev" <nova-gpu@lists.linux.dev>, Alexandre Courbot
	<acourbot@nvidia.com>, Eliot Courtney <ecourtney@nvidia.com>, John Hubbard
	<jhubbard@nvidia.com>
Subject: Re: [RFC PATCH 0/4] gpu: nova-core: create per-GPU misc devices and
 an ioctl interface
Thread-Topic: [RFC PATCH 0/4] gpu: nova-core: create per-GPU misc devices and
 an ioctl interface
Thread-Index: AQHdjCJiK1SjSQR2WE2BsAlaWeCodbddNawAgAFFbAA=
Date: Tue, 15 Dec 2026 19:22:55 +0000
Message-ID: <4cf5e98016956746c5d443fdb5a263531183aea0.camel@nvidia.com>
References: <20261214232400.2459837-1-ttabi@nvidia.com>
	 <DNKV33PH1T56.26QGCCBA6SCP@kernel.org>
In-Reply-To: <DNKV33PH1T56.26QGCCBA6SCP@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
user-agent: Evolution 3.56.2-9 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: MN6PR12MB8568:EE_|CHAPR12MB999250:EE_
x-ms-office365-filtering-correlation-id: 1e4cad2b-8e24-4e25-8df3-08df5ae0d232
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|376014|23010399003|1800799024|366016|18002099003|38070700021|22082099003|261102123227099003|10067099003|261021121427099003|261026140227099003|261022105027099003|261022075727099003|261028144727099003|6133799003|5023799004|56012099006|11063799006|4143699003;
x-microsoft-antispam-message-info:
 OH0WHdzHA4wn39hQD1afG5e4XI17wyQicugrBMdbGTZc+BM+5LoZHUDzh7+wMulZBA3a2fThLBT5lEvHRdzO/ppCM0P+vNxqnhXHIlJb2n7niIDlhu0bddEL9Y4S2ujtzjAvO8FbYLVEeVZbKzm0CPh3kBrudlG1x19jmoXmjSDv2ATpqFeHBe2EjwmvumHaVqTRn9y0PrsxCRaGANvHKUYwcFZFwF7dG6EBqvjbGV9KylX49pauKbu2k9sAXSW+LxCjP1deXLgqnF++111HFV7qZroVnWhVqayHOqhlDI55GsWboJKCwC85FdgGQ0Ya7vJ2Y9Bz5+QWs+Eztk5/9FTQAGrxzexpXDG6kiRTjMAxjFTNtReLUoQ2HGlz/0yROfSCQ3jZkm8WuQNL5ybbNkOHpnuRcLKYChxkuOYGfGYREUp9dlXD1mvZezbY7NK6GskRYaSNGVmQHB5CQFbbbALQbokXHrCL74m9taKzyyaW/gaWK+YpbsShJAv3uEgw2OFK++tnRitAuHCLpdQiiJXyoLI1j1UnqC9bg4IrvF72b6VuPz/hPzTrfV2LLY/0c9Yl9ZAgZrh9G0f3WaQogEvNzkGwukkTHCEMXIS+Md2jLcOJnE3Ag4BMECMnvNpnIhfHDPfLpw+mTL2cWYG9HjJF3Grd9eFWoREaNyo7yiTL3AZZBzYIhDEF+jt5Nvm0bS+WhOh2MZi+TMaSWJ1flr5Ms/ekDBkpeFy+0G0S+7k=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MN6PR12MB8568.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(23010399003)(1800799024)(366016)(18002099003)(38070700021)(22082099003)(261102123227099003)(10067099003)(261021121427099003)(261026140227099003)(261022105027099003)(261022075727099003)(261028144727099003)(6133799003)(5023799004)(56012099006)(11063799006)(4143699003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?OS9kVW0zQTB4R3VXMVBpN05RZWN0WjlCay92NXZOdThkeU96RVYzV3YwSnM4?=
 =?utf-8?B?cHZtNEw4b25HRndXYm5qQi9OUFQ5cmNQalVLRHBvU1JGckVkWmxmM0hBMThF?=
 =?utf-8?B?S2FkMUNvaHY0L29sdXVyd09yb1RxUmZOYnA0NlQvcnkweUxaOS9vS0pNYXFX?=
 =?utf-8?B?VXB2U1p2NCs5THZxTVF1VHVkQXZCSGE5MWU4SXdHbEtLQWVWQUpqQklVQ2lk?=
 =?utf-8?B?QWcyQ2dBcWZ2ZklmRmdyN3c5cklYUCtoRmJpQlQwampNcDBEdy8zclJ2MlBp?=
 =?utf-8?B?QU5mN0N4UUhoTy9MV1pmcVY1YVA5S05zVEhoWGhWcHF5M1BvaUIxaDRPNjNE?=
 =?utf-8?B?S1k0K2VjdEhBa2twaitNdmxLNnQ0bS96RExjYlduZVFqQTlxTkxybVF3MHFq?=
 =?utf-8?B?a0NMMEpBVjlSVzZrTzcyQ1lkYnJ3bHJ3MkdRV2ptSXp1QkRsb2hkV2ZLUXcx?=
 =?utf-8?B?cE0xWlk0MFFpbkRrMmFFWGpMZHY0ZjVOL1llcTFPMEJqeGpobzM3a1hWb0Yx?=
 =?utf-8?B?aGpLV3RycW1BcXFNREFNVU9Rd2drbGR6ZGpJL0NpYzVsK3MzTEpsTmxKY01C?=
 =?utf-8?B?bmk4MzhzNE9GaS81WG4xZ3RoaU9SclZsUjVZb3ZPREhTNktvdUF4L3owUURw?=
 =?utf-8?B?VFhpeVhiWlZyaVJ3aFIzam03Vi9NTlIwdkV3RkVBVE1YTnluU3RNUnBEN0d2?=
 =?utf-8?B?WUtwcFgvYms3U2N4NkhqdWd3QkwvRzFkcmR3TVpxbVZ1RUFFS3JVd3NzZnNl?=
 =?utf-8?B?OWNzQWdNWWcrZDZRZzZNcUd5Q2t2Mi9LZVF3WU5sN3lZT0IzWXhRNXBIc2tR?=
 =?utf-8?B?N1JWcDdxWVlrN0sxVm1mVkpsODYzdmVvc3Nydlh1dExMMkVTYS9vdzhuUzRy?=
 =?utf-8?B?dktzRm8xZ0w3RVlHWndDWmZuNGlSOFltMWtwYSt4VHp1TDc0S29FR2YvcHNX?=
 =?utf-8?B?aTZKQmxXUkhoNng4U2JQWEc1Q0lXV1NMSHpEait5S2VjOTNtR1pvdjdOTlRv?=
 =?utf-8?B?V3hlRS9KL1ZkYytsc1c2WUM2SXZhdDZMZVhLelNqRitlUW9zZStVNFNkNkFT?=
 =?utf-8?B?b1RCTjErNVMxQTZtZEdlV0ZvRDFlSmR3bEV6T0dBWDhpMlZlNXlHUUFmZDRr?=
 =?utf-8?B?NU0yTzY5RE8zV1ZucDRqNEJOci9RWXR0QXBpbU9HdG5yOTFoL1JSazlsM2NZ?=
 =?utf-8?B?U1p4WmFvRnhCRmlRNkl0WGtVQ3V0V2VNbVcwWUlUZVhHekJURWlzMTRUdmV6?=
 =?utf-8?B?a1owcDhTcU8wT2pYUTJpZlltVXl6bThZUEdZZDkrRUZvWFp5NVlDR3I5bFlJ?=
 =?utf-8?B?QlB1TkIyc2cvWVQ0Q2RHWnQwUTRadXRwYisxS3Z3QWtxcFNCUS81eTY0UGpZ?=
 =?utf-8?B?NmlMUy9MRzBNZXIyQjdibnRMUEZ5Qzc4VFRmbG9aOVJ1WU5JN3hWdm9nRHV0?=
 =?utf-8?B?RnRXc2Y5b21kZkQ4eUFaR05QZXBONEVLa2lBZXlUQUh3MzJvbjlKSFl0Ympz?=
 =?utf-8?B?KzU4MVA3dmd4UEdHWUx6elA2Y1p1bkp6N09FRDIxSmdpQTFaeU40N2Y5bEh1?=
 =?utf-8?B?aThWdWFIRC9tdmp6L0tHZ3MzYU53cnE0L0hWaUNYelBaRFdPTHpTS25kSFhp?=
 =?utf-8?B?V2hUdk8vb2xSU0lOQS92UU5zYktnVFJoMjJacFpRY3d3Sk5qQ1ZwU1RMb2pr?=
 =?utf-8?B?OUgrK0ZWRzhOcEdGbGFmaTN5cms1c21KT2NIdkhVazFhSFZNQ2ZtQWs2TjA1?=
 =?utf-8?B?V1JWeEgyL3VSSVdwSFRWRG9ndXJzRktIUE5SRlhZT3RCeXhPV2Z6WG5FVWNM?=
 =?utf-8?B?RE4xU1BqNFp2N2NwTS9icmF6QnhXVWIzSzhKbitNTVJiL3RpYUhqWGlmR0ps?=
 =?utf-8?B?QVRRTnM0QTlQcnN6bTBFLzY1WEJ4eGJZdkw4M1lIbDN3ZEJDN2Rxd3Y3RWVE?=
 =?utf-8?B?RlRxZUNsNnZMM3lTNnIvWHpUUlA4ckVEY2NzeHBQUUJ3cFZwc0hFNGVhMHlX?=
 =?utf-8?B?RnBzZ0Fqb3pQSG9rZ1dna2FJTXlEUWZmZDFRMmhHUlZuay8wY3E4Y2ZTeDRB?=
 =?utf-8?B?ZjVtRFQ4ZWMyUlpJRVlEbjFoSGNadTZEbllnU3dGMFY0dkNCdG5ZVWVUR2RT?=
 =?utf-8?B?QUVzSk1LQWdWZDFyN3VHcVhaYVlzTWhIajhQYW1MUGNOc01oVCtqc1FIYXJY?=
 =?utf-8?B?S251ZW4rOTFEa0dyTUxEMkJ1bjNjYmNOQ2VxbjZQc0hjbkRHeEJ6YzJ0cWhK?=
 =?utf-8?B?WGNGcE93bTdvbnFoU0RoT1NKQ2dmNHI2Y3Z5azBTZGhLMUQvRGlqWE44SlB3?=
 =?utf-8?B?Q3h3clpzWXlEMUg1dy9kTTlreE5tenVuSUV4UGRVUTgyRk4wdzAwUT09?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <73ACC021785F494C84169E22880C7DCE@namprd12.prod.outlook.com>
Content-Transfer-Encoding: base64
X-Mailing-List: nova-gpu@lists.linux.dev
List-Id: <nova-gpu.lists.linux.dev>
List-Post: <mailto:nova-gpu@lists.linux.dev>
List-Help: <mailto:nova-gpu+help@lists.linux.dev>
List-Subscribe: <mailto:nova-gpu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:nova-gpu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:nova-gpu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: MN6PR12MB8568.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1e4cad2b-8e24-4e25-8df3-08df5ae0d232
X-MS-Exchange-CrossTenant-originalarrivaltime: 15 Dec 2026 19:22:55.5351
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 4QUu1I4hORwor8GH/pFPSg/NFC/9q4X382jvKUnmypyd+HZmbPK9Q1KPE14agCzepP9XAGekiWK2UkegsIbl6w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CHAPR12MB999250

T24gVHVlLCAyMDI2LTEyLTE1IGF0IDAwOjU4ICswMTAwLCBEYW5pbG8gS3J1bW1yaWNoIHdyb3Rl
Og0KPiBPbiBUdWUgRGVjIDE1LCAyMDI2IGF0IDEyOjIzIEFNIENFVCwgVGltdXIgVGFiaSB3cm90
ZToNCj4gPiBBZGQgYSBzdHViIGlvY3RsIGludGVyZmFjZSB0byBub3ZhLWNvcmUgdGhhdCBpcyBl
eHBvc2VkIHZpYSB0aGUgbWlzYw0KPiA+IGRldmljZSBsYXllciwgb25lIGRldmljZSBwZXIgR1BV
LiAgSW4gb3JkZXIgdG8gbWFrZSBHU1AtUk0gY2FsbHMNCj4gPiBvciBhY2Nlc3MgdGhlIFBDSSBk
ZXZpY2UsIHRoZSBpb2N0bCBoYW5kbGVyIGdyYWJzIGEgTm92YUNvcmVBcGkgcmVmZXJlbmNlLg0K
PiA+IEJ1dCBzaW5jZSB0aGUgR1BVIGNhbiBiZSB1bmJvdW5kIHdoaWxlIHRoZSBmaWxlIGRlc2Ny
aXB0b3IgaXMgb3BlbiwNCj4gPiB3ZSBuZWVkIGludHJvZHVjZSB0aGUgR3B1R2F0ZSBtZWNoYW5p
c20gZm9yIGdyYWJiaW5nIGEgTm92YUNvcmVBcGkNCj4gPiBoYW5kbGUgb25seSBpZiB0aGUgR1BV
IGlzIHN0aWxsIGF2YWlsYWJsZS4NCj4gDQo+IFNlZW1zIHRoZXJlIHdhcyBzb21lIG1pc3VuZGVy
c3RhbmRpbmcgaGVyZS4gTXkgc3VnZ2VzdGlvbiB3YXMgdG8gYnlwYXNzIHRoZQ0KPiAnc3RhdGlj
IGxpZmV0aW1lIHJlcXVpcmVtZW50IHVuc2FmZWx5IGFuZCBpZ25vcmUgdGhlIGZhY3QgdGhhdCBp
dCBpcyBicm9rZW4gZm9yDQo+IHlvdXIgbG9jYWwgZGV2ZWxvcG1lbnQsIHN1Y2ggdGhhdCB5b3Ug
Y2FuIGZvY3VzIG9uIHdvcmtpbmcgb24gdGhlIGNvZGUNCj4gbWlzY2RldmljZSB3aWxsIHNlcnZl
IGV2ZW50dWFsbHkuDQoNCkkgd2FzIG5vdCBhd2FyZSB0aGF0IHlvdSBoYWQgYWxyZWFkeSBoYWQg
aW1wbGVtZW50ZWQgc28gbXVjaCwgYW5kIEkgZGlkbid0IHdhbnQgdG8gbWVzcyB3aXRoIHRoZQ0K
bWlzYyBsYXllciBkaXJlY3RseS4gIA0KDQpJIGFsc28gaGFwcGVuIHRvIGJlIGEgYmlnIGZhbiBv
ZiBDdW5uaW5naGFtJ3MgTGF3Lg0KDQo+IFRoaXMgaXMgdGhlIHdyb25nIGFwcHJvYWNoIGFuZCB0
aGUgc3luY2hyb25pemF0aW9uIGJlbG9uZ3MgaW50byB0aGUgbWlzY2RldmljZQ0KPiBjb3JlIGNv
ZGUgb24gdGhlIEMgc2lkZSwgdGhlcmUgYXJlIGFsc28gZXhpc3RpbmcgQyBkcml2ZXJzIGJyb2tl
biBkdWUgdG8gdGhpcy4NCj4gDQo+IEkgYWxyZWFkeSBoYXZlIHBhdGNoZXMgWzFdIHRvIGFkZHJl
c3MgdGhpcyBwcm9wZXJseSBpbiB0aGUgQyBjb2RlLCBtaWdyYXRlIHRoZQ0KPiBSdXN0IGNvZGUs
IGZpeCBhIGNvdXBsZSBvZiBwcmVleGlzdGluZyBidWdzIGFsb25nIHRoZSB3YXkgYW5kIGFkZCBz
dXBwb3J0IGZvciBhDQo+IHBhcmVudCAoYnVzKSBkZXZpY2UuIFBsZWFzZSBidWlsZCBvbiB0b3Ag
b2YgdGhvc2UuIEkgd2lsbCBzZW5kIHRoZW0gb3V0IGFzDQo+IHByb3BlciBwYXRjaCBzZXJpZXMg
dG9tb3Jyb3cuDQoNCk9rLiAgSXQgbG9va3MgbGlrZSB0aGUgb25seSB0aGluZyB5b3UncmUgbWlz
c2luZyBpcyB0aGUgaW9jdGwgaGFuZGxlci4NCg==
