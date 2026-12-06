<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:msxsl="urn:schemas-microsoft-com:xslt" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
	
	<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:template name="tbaoHeader">	
	<xsl:param name="mauTBao"/>
	<xsl:param name="soTBao"/>
	<xsl:param name="ngayTBao"/>
	<xsl:param name="motaTBao"/>
	<xsl:param name="motaTBao_1"/>
	<xsl:param name="motaTBao_2"/>
	<xsl:param name="coquanthuecaptren"/>
	<xsl:param name="coquanthue"/>
	<xsl:param name="kieuTBao"/>
	<xsl:param name="diaDanh"/>
	<br/>
	<!--<div class="box_chuyen_doi" >Văn bản chuyển đổi từ <br/>Văn bản điện tử</div>-->
	<br/>
	
						<br/>
						<table cellpadding="0" cellspacing="0" width="100%">
						<tr style="float:right">
						<td style="float:right">
						<div class="box_mau_so">Mẫu số: <span style="font-weight:bold;">
								<xsl:value-of select="$mauTBao"/>
							</span>
							<br/>
							<span style="font-style: italic;">(Ban hành kèm theo thông tư)
							<br/>
							số 156/2013/TT-BTC ngày
							<br/>
							6/11/2013 của Bộ tài chính</span>
						</div>
						</td>
						</tr>
						</table>
						<table cellpadding="0" cellspacing="0" width="100%">
		<tbody>
			
			<tr>
				<td width="30%">
					<div align="center" style="margin:0; padding:0;">
						<span style="text-transform:uppercase"><xsl:value-of select="$coquanthuecaptren"/></span> <br/>
						<span style="font-weight:bold;text-transform:uppercase;font-size:14px;"><xsl:value-of select="$coquanthue"/></span><br/>
						 Số: <xsl:value-of select="$soTBao"/>
					</div>
				</td>
				<td width="70%">
					<div align="center" style="margin:0; padding:0; ">
					<span style="font-weight:bold;font-size:14px;">CỘNG HÒA XÃ HỘI CHỦ NGHĨA VIỆT NAM</span><br/>
					<span style="font-weight:bold;font-size:14px;">Độc lập-Tự do-Hạnh phúc</span><br/>
					----------oOo----------<br/>
					<i><xsl:value-of select="$diaDanh"/>, Ngày <xsl:value-of select="ihtkk:stringDatetime($ngayTBao,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime($ngayTBao,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime($ngayTBao,'yyyy')"/></i>
					</div>
				</td>
			</tr>
			<tr>
				<td colspan="2" align="center">
					<br/><br/><br/>
					<p style="font-weight:bold;font-size:14px;"><xsl:value-of select="$kieuTBao"/></p>
					<div style="font-weight:bold;">
					<xsl:value-of select="$motaTBao"/>
					<br/>
					<xsl:value-of select="$motaTBao_1"/>
					<br/>
					<xsl:value-of select="$motaTBao_2"/>
					</div>
				</td>
			</tr>
		</tbody>
	</table>
	
</xsl:template>
	
	<xsl:template match="/">
		<xsl:for-each select="TBaoThueDTu">
		<xsl:variable name="tbThue" select="./TBaoThue"/>
		<xsl:variable name="ttinChung" select="$tbThue/TTinChung"/>
		<xsl:variable name="ndungTBao" select="$tbThue/NDungTBao"/>
		<xsl:call-template name="tbaoHeader">
			<xsl:with-param name="mauTBao" select="'01/QĐ-TK'"/>
			<xsl:with-param name="soTBao" select="$ttinChung/TTinTBaoThue/soTBao"/>
			<xsl:with-param name="ngayTBao" select="$ttinChung/TTinTBaoThue/ngayTBao"/>
			<xsl:with-param name="kieuTBao" select="'QUYẾT ĐỊNH'"/>
			<xsl:with-param name="motaTBao" select="'Về việc cưỡng chế thi hành quyết định hành chính thuế'"/>
			<xsl:with-param name="motaTBao_1" select="'bằng biện pháp trích tiền từ tài khoản của đối tượng bị cưỡng chế'"/>
			<xsl:with-param name="motaTBao_2" select="'tại kho bạc nhà nước, tổ chức tín dụng'"/>
			<xsl:with-param name="coquanthuecaptren" select="$ndungTBao/coQuanCapTren"/>
			<xsl:with-param name="coquanthue" select="$ttinChung/CQT/tenCQT"/>
			<xsl:with-param name="diaDanh" select="$ndungTBao/diaDanh"/>
		</xsl:call-template>
					<div class="content">
					<hr class="table_hr3"/>
					<div class="align-c align-j b">(THỦ TRƯỞNG CƠ QUAN BAN HÀNH QUYẾT ĐỊNH CƯỠNG CHẾ)</div>
					<br/>
							<p class="align-j fz18_5px">
								          Căn cứ Nghị định số 129/2013/NĐ-CP ngày 16/10/2013 của Chính phủ quy định về xử lý vi phạm hành chính về thuế và cưỡng chế thi hành quyết định hành chính thuế;
								<br/>
								          Căn cứ Thông tư số 215/2013/TT-BTC ngày 31/12/2013 của Bộ Tài chính hướng dẫn về cưỡng chế thi hành quyết định hành chính thuế;
							</p>
							<p class="align-j fz18_5px">	
								<xsl:if test="$ndungTBao/TTinCanCuQD/ttinCanCuVBan !=''">
									<span>
										          <xsl:value-of select="$ndungTBao/TTinCanCuQD/ttinCanCuVBan"/>;
									</span>
								</xsl:if>								
							</p>
							<p class="align-j fz18_5px">																
								<xsl:if test="$ndungTBao/TTinCanCuQD/ccuTHanhQDHChinhThue !=''">
									<span>
										          <xsl:value-of select="$ndungTBao/TTinCanCuQD/ccuTHanhQDHChinhThue"/>
									</span>
								</xsl:if>				
							</p>
							<p class="align-j fz18_5px">
								          Theo đề nghị của
								<xsl:if test="$ndungTBao/TTinCanCuQD/theoDNghiCua !=''">
									<span>
										<xsl:value-of select="$ndungTBao/TTinCanCuQD/theoDNghiCua"/>,
									</span>
								</xsl:if>
							</p>
							<p class="align-c fz17px">
								<b>QUYẾT ĐỊNH:</b>
							</p>
							<p class="align-j fz18_5px">
								          <b>Điều 1.</b> Cưỡng chế bằng biện pháp trích tiền từ tài khoản của đối tượng bị cưỡng chế tại Kho bạc nhà nước/Ngân hàng thương mại/Tổ chức tín dụng để thi hành quyết định hành chính thuế số
								<xsl:if test="$ndungTBao/QuyetDinh/Dieu1/TTinBienPhapCChe/thiHanhQDHChinhThueSo !=''">
									<span>
										<xsl:value-of select="$ndungTBao/QuyetDinh/Dieu1/TTinBienPhapCChe/thiHanhQDHChinhThueSo"/>
									</span>
								</xsl:if>
								ngày
								<xsl:value-of select="substring($ndungTBao/QuyetDinh/Dieu1/TTinBienPhapCChe/thiHanhQDHChinhThueNgay,9,2)"/>
								tháng
								<xsl:value-of select="substring($ndungTBao/QuyetDinh/Dieu1/TTinBienPhapCChe/thiHanhQDHChinhThueNgay,6,2)"/>
								năm
								<xsl:value-of select="substring($ndungTBao/QuyetDinh/Dieu1/TTinBienPhapCChe/thiHanhQDHChinhThueNgay,1,4)"/>
								của
								<xsl:if test="$ndungTBao/QuyetDinh/Dieu1/TTinBienPhapCChe/thiHanhQDHChinhThueCua !=''">
									<span>
										<xsl:value-of select="$ndungTBao/QuyetDinh/Dieu1/TTinBienPhapCChe/thiHanhQDHChinhThueCua"/>;
									</span>
								</xsl:if>
								<br/>
								<div>
								          1. Đối với: ông (bà)/tổ chức bị cưỡng chế, địa chỉ, mã số thuế:
								<xsl:if test="$ndungTBao/QuyetDinh/Dieu1/tenDTuongBiCChe !=''">
									<xsl:value-of select="$ndungTBao/QuyetDinh/Dieu1/tenDTuongBiCChe"/>
								</xsl:if>
								<xsl:if test="$ndungTBao/QuyetDinh/Dieu1/diaChiDTuongBiCChe !=''">,
								địa chỉ: <xsl:value-of select="$ndungTBao/QuyetDinh/Dieu1/diaChiDTuongBiCChe"/>
								</xsl:if>								
								<xsl:if test="$ndungTBao/QuyetDinh/Dieu1/mstDTuongBiCChe !=''">,
								mã số thuế: <xsl:value-of select="$ndungTBao/QuyetDinh/Dieu1/mstDTuongBiCChe"/>;
								</xsl:if>
								</div>
								<div>
								          2. Lý do bị cưỡng chế:
								<xsl:if test="$ndungTBao/QuyetDinh/Dieu1/lyDoCChe !=''">
									<span>
										<xsl:value-of select="$ndungTBao/QuyetDinh/Dieu1/lyDoCChe"/>;
									</span>
								</xsl:if>
								</div>
								<div>
								(Ghi cụ thể trường hợp bị cưỡng chế theo quy định tại Điều 2 Thông tư số 215/2013/TT-BTC ngày 31/12/2013).
								</div>
								<div>
								          3. Số tiền bị cưỡng chế:
								<xsl:if test="$ndungTBao/QuyetDinh/Dieu1/soTienBiCChe !=''">
									<span>
										<xsl:value-of select="ihtkk:formatNumber($ndungTBao/QuyetDinh/Dieu1/soTienBiCChe)"/>
									</span>
								</xsl:if>
								</div>
								<div>
								          Số tài khoản của đối tượng bị cưỡng chế
								<xsl:if test="$ndungTBao/QuyetDinh/Dieu1/stkDTuongBiCChe !=''">
									<span>
										<xsl:value-of select="$ndungTBao/QuyetDinh/Dieu1/stkDTuongBiCChe"/>
									</span>
								</xsl:if>
								mở tại kho bạc nhà nước/tổ chức tín dụng
								<xsl:if test="$ndungTBao/QuyetDinh/Dieu1/noiMoTKhoanBiCChe !=''">
									<span>
										<xsl:value-of select="$ndungTBao/QuyetDinh/Dieu1/noiMoTKhoanBiCChe"/>
									</span>
								</xsl:if>
								(nếu có);
								</div>
								<div>
								          Yêu cầu Kho bạc nhà nước/Ngân hàng thương mại/Tổ chức tín dụng phong tỏa tài khoản
								<xsl:if test="$ndungTBao/QuyetDinh/Dieu1/d11TT215TKBiPToa !=''">
									<span>
										<xsl:value-of select="$ndungTBao/QuyetDinh/Dieu1/d11TT215TKBiPToa"/>
									</span>
								</xsl:if>
								(đối với trường hợp thực hiện theo qui định tại điểm d Khoản 3 Điều 11 Thông tư số 215/2013/TT-BTC);
								</div>
								
							</p>
							<p class="align-j fz18_5px">
								          <b>Điều 2.</b> Ông (bà)/tổ chức
								<xsl:if test="$ndungTBao/QuyetDinh/Dieu2/ttinDTuongNChinhTHienQD !=''">
									<span>
										<xsl:value-of select="$ndungTBao/QuyetDinh/Dieu2/ttinDTuongNChinhTHienQD"/>
									</span>
								</xsl:if>
								phải nghiêm chỉnh thực hiện Quyết định này và phải chịu mọi chi phí về việc tổ chức thực hiện các biện pháp cưỡng chế theo quy định của pháp luật.
							</p>
							<p class="align-j fz18_5px">
								          Kho bạc nhà nước/Ngân hàng thương mại/Tổ chức tín dụng
								<xsl:if test="$ndungTBao/QuyetDinh/Dieu2/ttinToChucCoTrachNhiemTrichNo !=''">
									<span>
										<xsl:value-of select="$ndungTBao/QuyetDinh/Dieu2/ttinToChucCoTrachNhiemTrichNo"/>
									</span>
								</xsl:if>
								có trách nhiệm trích số tiền nêu tại Điều 1 của Quyết định này để nộp vào tài khoản số
								<xsl:if test="$ndungTBao/QuyetDinh/Dieu2/trichTienVaoTKSo !=''">
									<span>
										<xsl:value-of select="$ndungTBao/QuyetDinh/Dieu2/trichTienVaoTKSo"/>
									</span>
								</xsl:if>
								mở tại kho bạc
								<xsl:if test="$ndungTBao/QuyetDinh/Dieu2/trichTienVaoKBNN !=''">
									<span>
										<xsl:value-of select="$ndungTBao/QuyetDinh/Dieu2/trichTienVaoKBNN"/>
									</span>
								</xsl:if>
								.Trường hợp trên tài khoản của ông (bà)/tổ chức
								<xsl:if test="$ndungTBao/QuyetDinh/Dieu2/ttinDTuongNChinhTHienQD !=''">
									<span>
										<xsl:value-of select="$ndungTBao/QuyetDinh/Dieu2/ttinDTuongNChinhTHienQD"/>
									</span>
								</xsl:if>
								nhỏ hơn số tiền trên Quyết định cưỡng chế nợ thì Kho bạc nhà nước/Ngân hàng thương mại/Tổ chức tín dụng
								<xsl:if test="$ndungTBao/QuyetDinh/Dieu2/ttinToChucCoTrachNhiemTrichNo !=''">
									<span>
										<xsl:value-of select="$ndungTBao/QuyetDinh/Dieu2/ttinToChucCoTrachNhiemTrichNo"/>
									</span>
								</xsl:if>
								vẫn phải trích số tiền còn lại sau khi trừ đi số dư tối thiểu để duy trì tài khoản và tiếp tục theo dõi, trích tiếp số tiền phát sinh có trên tài khoản của đơn vị trong thời gian quyết định có hiệu lực.
							</p>
							<div>
							          <b>Điều 3.</b> Quyết định này có hiệu lực kể từ ngày
								<xsl:if test="$ndungTBao/QuyetDinh/Dieu3/ngayHLucQDTu !=''">
									<span>
										<xsl:value-of select="concat(substring($ndungTBao/QuyetDinh/Dieu3/ngayHLucQDTu, 9,2),'/',substring($ndungTBao/QuyetDinh/Dieu3/ngayHLucQDTu, 6,2),'/',substring($ndungTBao/QuyetDinh/Dieu3/ngayHLucQDTu, 1,4))"/>
									</span>
								</xsl:if>
								đến ngày
								<xsl:if test="$ndungTBao/QuyetDinh/Dieu3/ngayHLucQDDen !=''">
									<span>
										<xsl:value-of select="concat(substring($ndungTBao/QuyetDinh/Dieu3/ngayHLucQDDen, 9,2),'/',substring($ndungTBao/QuyetDinh/Dieu3/ngayHLucQDDen, 6,2),'/',substring($ndungTBao/QuyetDinh/Dieu3/ngayHLucQDDen, 1,4))"/>;
									</span>
								</xsl:if>
							</div>
							<div>
							<xsl:if test="$ndungTBao/QuyetDinh/Dieu3/soQDCu !=''">
								<span>
									          <xsl:value-of select="$ndungTBao/QuyetDinh/Dieu3/soQDCu"/>
								</span>
							</xsl:if>
							</div>
							<div>
							          Quyết định có
							<xsl:if test="$ndungTBao/QuyetDinh/Dieu3/soTrangQD !=''">
								<span>
									<xsl:value-of select="$ndungTBao/QuyetDinh/Dieu3/soTrangQD"/>
								</span>
							</xsl:if>
							trang không tách rời, được đóng dấu giáp lai giữa các trang.
							</div>
							<div>
							Quyết định này được giao cho ông (bà)/tổ chức
							<xsl:if test="$ndungTBao/QuyetDinh/Dieu3/ttinDTuongDuocGiaoTHienQD !=''">
								<span>
									<xsl:value-of select="$ndungTBao/QuyetDinh/Dieu3/ttinDTuongDuocGiaoTHienQD"/>
								</span>
							</xsl:if>
							để thực hiện.
							</div>
							<div>
							          Quyết định này được gửi cho:
							<xsl:for-each select="$ndungTBao/QuyetDinh/Dieu3/TTinDTuongDuocGuiQD">
							<div>
							          
							<countNo>
								<xsl:value-of select="position()"/>.
							</countNo>
							<xsl:if test="guiCho !=''">
								<xsl:value-of select="guiCho"/>
							</xsl:if>
							để
							<xsl:if test="guiDe !=''">
								<xsl:value-of select="guiDe"/>
							</xsl:if>
							</div>
								</xsl:for-each>
							</div>
							<table style="page-break-inside: avoid;width:100%">
								<tr>
								<td style="width:40%;padding-left:50px;"><span style="font-style:italic;font-weight:bold">Nơi nhận:</span><br/>
								<xsl:for-each select="$ndungTBao/NoiNhan/CTietNoiNhan">
								- <xsl:value-of select="tenNoiNhan"/><br/>
								</xsl:for-each>
								- Lưu VT,
								<xsl:for-each select="$ndungTBao/NoiNhan/CTietLuu">
								 <xsl:value-of select="luu"/><br/>
								</xsl:for-each>
								</td>
								<td style="width:60%;text-align:center;">
								<xsl:if test="$ndungTBao/TTinKy/hThucKy !=''">
								<xsl:if test="$ndungTBao/TTinKy/hThucKy = '01'">
								<span style="font-weight:bold;text-transform:uppercase;">KT: <xsl:value-of select="$ndungTBao/TTinKy/chucDanhCBTUyQuyen"/></span><br/>
								</xsl:if>
								</xsl:if>
								<xsl:if test="$ndungTBao/TTinKy/chucDanhCBTKy !=''">
								<span style="font-weight:bold;text-transform:uppercase;"><xsl:value-of select="$ndungTBao/TTinKy/chucDanhCBTKy"/></span><br/>
								(Ký, ghi rõ họ tên và đóng dấu)
								</xsl:if> 
								<br/>
								<br/>
								<xsl:value-of select="$ndungTBao/TTinKy/tenCBTKy"/>
								</td>
								</tr>
							</table>
								<br/>
								<br/>
								<br/>
					</div>
		</xsl:for-each>
		<table style="page-break-inside: avoid;width:100%">
			<tr>
				<td>
					<div id="sigDiv"/>
				</td>
			</tr>
		</table>
	</xsl:template>
</xsl:stylesheet>