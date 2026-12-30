Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798644381;
	b=Nr/IHqJWR69iAmxvoNBVl850UdnHxUAEs25bD9DVX9cbmvcgmG9z2oS/HYTGTfBfbZ/r
	 mLzK1ICTQReCCd1fpxbtaJlY6Hd8PV+HgrNP+EEtcnTzFc52NMHFsTmmqnCZ8pqkSQXlk
	 ftwl6lA/YWVqWEIwdIjpli/ocfW6bOoWnbARFUxJySX5fDvhZ6X/clatPGAtccUihOdXn
	 5f+VAbWmUja/Y6sGlEdp9l1pxXw4qR6EqUttA/Q9qJhIqPtcuyfQS2YBnvx5ixQ5TlfVY
	 9mpsX5MrWFyGLsfRrAyvPfCBtSP/HDSTkrrDvEJIdtt+foQmzOtgCZal3/B4GdRbp/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798644381;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:X-ME-Received:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=sCK9a3+5fkEJqrAiINPQUuwvbIvUBk9o3sB5A8Wl1/Q=;
	b=2wuRzMt/DwDC5BJc8wOgMtBxyy9s1S5UytsI1y9CWaI8pR1a2wTdkjb2rlvo22uSrwEL
	 vNTXVq2ibMtgvXzPAemTBJPyP6fq9ugEX3I6ZKhANIFx5cfa7Y/MvgTw1gvmKJ248VteQ
	 y7aRsV/UdV3JcCzK1zcowKKJQ3zu6ZBW3g6n4dWpm07lgz2EzOfiOyt3woFboJStIbS2W
	 5wG9dI7lftArX0+LdDC7OHcPPk2YqSHHxS5JpzpD9lsqjI8p+Nn8hMTVhRb7BZTTdRQF1
	 OYC3pnRXmm7Hs8q9/7QLboTXxb4WvfCWyH8ToKSnciwcZjBDerXN8MlCoFYCedeWfHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="EEa95w/i";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35239606A684
	for <nova-gpu@lists.linux.dev>; Wed, 30 Dec 2026 15:26:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EEa95w/i
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9FAD41F000DC;
	Wed, 30 Dec 2026 15:26:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798644380;
	bh=sCK9a3+5fkEJqrAiINPQUuwvbIvUBk9o3sB5A8Wl1/Q=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=EEa95w/iwK2QCAppvpM2aIhqDbe6AfgpklGH0/ScoOLwMJ/UT1laF7Wi1JHZAGXMo
	 ih4xE2kv8QL+ZexjmTWBJdo6Zi82e+laFUqwgr0eKBWbaG/glU0zAMPbz90tdGlExH
	 U4L21Wp0svm/WB2B1jlPHVR7w3VDPPcZ0BIMktYqdNyf35H91I1E4qogk86ZzS8l6R
	 LK0MMxMVS6TejJDQW3UFRfOXrh71wnfrc4J9ogmwJ+QhI0Hhh1cbJtO3j+28X8UG6d
	 s4a79RYy7VOuXbz87ZgPiv4A7E4EvmBOvo8KtRrBuEOmWqKxwmiKLStSCdI5dL+9R+
	 RDAmv2boftLRg==
Received: from ams-compute-01.internal (ams-compute-01.internal [10.64.2.61])
	by mailfauth.ams.internal (Postfix) with ESMTP id 0E865198003A;
	Wed, 30 Dec 2026 10:26:18 -0500 (EST)
Received: from ams-frontend-01 ([10.64.2.36])
  by ams-compute-01.internal (MEProxy); Wed, 30 Dec 2026 10:26:18 -0500
X-ME-Sender: <xms:mSI1az1AEtA43Yjwo-z6pEZQb0Sme9oPS-yYXadmMC8-C6j06TuOyg>
    <xme:mSI1aze_0n3LioLWBiTe7KYCiWy6AFzZs5otFjNfGnaIjNi5o6Xkdr6XPrOHfwAzV
    4dDLZfFWyX660U_MEdr2VG0rqzN6f2J4sYR-KhaOv7sesC9gdLCBSCg>
X-ME-Received: <xmr:mSI1a9KT8X46VsKtI_yhcf0qpGUnv708BybYIGfCAUKbfdLTw00gxvVEWEe-H8U4Uug>
X-ME-Proxy-Cause: dmFkZTFJ+0nQ3QARCqlPNq120sUuFR1vw79Jd5CX/8WTrdydvywG2kTNjuaUmZ/KYqHeVS
    ATyzjgbblIyRJtP3cBRC+KHhxiW/zlXnzIMnIg0sg/kmGk4txGWEWh4K6GkolEPpucsgIi
    L9lPvodm0hIiEaeRan9K+swqZLw9YCrbtwniIDKRI3jgGNXVFxaQ8iSiQPq+MDS2f0gxx7
    WhrCkhoep8RmiNsyFY1IEvqEZ3UyZAX2hrRyEvVKlnfYz2mcl8JTi+AWvjYaBejQwkSosF
    ugjpAPaWAAqzlhQhMBWpRVaI0TjpAIwUEu9uReiiGYefDO8G3yaaBtOFuKPHVCxO+d8kAn
    aCJdMNAXf3uOFUGC8WE6QIV+BZFA/vpowJMUwqSBx4Ux5oLlSmWZjTgdrRV9aXz9QkUszc
    n6joWiStu4aXZ2NhJVx25swFDDFzrVd4g5TzQbCfxg+F4cpw5Pkbf+eRdymPyZxk6G6R3p
    H9nokPex5HhMCGzAwo2FhN2OxameOa9oc/K3nn3+rVWUaCgMOJQVX7HdeuwocnXtRbXZGS
    DOeh/m0x4Bfw4PvFkh2E/OiuUVQzNm2y+0kGtc9w937GuKMZ16UJUroKk21+sJ6qUHVNpC
    BE/nwmRtsKkQ2m+jXDSATLpbgdHu8DbibnG8MTKQ9pJMnF4B16fT7xjgrFHw
X-ME-Proxy: <xmx:miI1axFTOX2WdOLBohNPEzo78bRfwg2s66sZJsr9lj02BfME5V4tRA>
    <xmx:miI1a86tWznJO9cBpemmD619dAX1bVqQV6qLEB1V302eFw0cusAayQ>
    <xmx:miI1a01y-7zOMZTkQ4PYVJwVohYAj5TF101AmsoAR906F8peNWH3Bg>
    <xmx:miI1awgrrDZHxHcbchtkMXq57EsHWx8oRpMIcWva76A9kREgXPt6lQ>
    <xmx:miI1a4S6DbaRm9H4JZA4f2etMzYPPb6-qTTtHSM2G2-gKO5zozRy_nQC>
Feedback-ID: i78584a88:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 30 Dec 2026 10:26:14 -0500 (EST)
Message-ID: <f1f120c7-263a-4c2a-badf-3237a5e33ffb@kernel.org>
Date: Wed, 30 Dec 2026 16:26:13 +0100
X-Mailing-List: nova-gpu@lists.linux.dev
List-Id: <nova-gpu.lists.linux.dev>
List-Post: <mailto:nova-gpu@lists.linux.dev>
List-Help: <mailto:nova-gpu+help@lists.linux.dev>
List-Subscribe: <mailto:nova-gpu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:nova-gpu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:nova-gpu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] gpu: nova-core: wait for FSP to become idle before
 sending a command
To: Zhi Wang <zhiw@nvidia.com>
Cc: acourbot@nvidia.com, airlied@gmail.com, simona@ffwll.ch,
 ojeda@kernel.org, alex.gaynor@gmail.com, boqun.feng@gmail.com,
 gary@garyguo.net, bjorn3_gh@protonmail.com, lossin@kernel.org,
 a.hindborg@kernel.org, aliceryhl@google.com, tmgross@umich.edu,
 jhubbard@nvidia.com, ecourtney@nvidia.com, apopple@nvidia.com,
 nova-gpu@lists.linux.dev, linux-kernel@vger.kernel.org, zhiwang@kernel.org
References: <20261230093717.210513-1-zhiw@nvidia.com>
From: Danilo Krummrich <dakr@kernel.org>
Content-Language: en-US
In-Reply-To: <20261230093717.210513-1-zhiw@nvidia.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/30/26 10:37 AM, Zhi Wang wrote:
>      /// Writes `packet` to FSP EMEM and updates the queue pointers to notify FSP.
> +    /// Waits for both queues to become empty before writing `packet`. Returns `ETIMEDOUT` if
> +    /// either queue remains busy.
>      ///
>      /// Returns `EINVAL` if `packet` is empty or its length is not 4-byte aligned.
>      pub(crate) fn send_msg(&mut self, packet: &[u8]) -> Result {
>          if packet.is_empty() {
>              return Err(EINVAL);
>          }
> +        read_poll_timeout(
> +            || Ok(self.is_idle()),
> +            |&idle| idle,
> +            Delta::from_micros(100),

In recv_msg() we use the same timeout, but a 10ms interval to recheck (which
seems reasonable).

Given that we expect a much lower latency here, is the timeout still a good fit?

> +            Delta::from_millis(FSP_MSG_TIMEOUT_MS),

The only other user of this is recv_msg() and it also calls Delta::from_millis()
on it.

Can we just remove FSP_MSG_TIMEOUT_MS and instead define FSP_MSG_TIMEOUT as
Delta?

> +        )?;
