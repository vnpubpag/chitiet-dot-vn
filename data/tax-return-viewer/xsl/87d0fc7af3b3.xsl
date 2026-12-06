<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
 <xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="DKyThue/TTinChung"/><xsl:param name="ngayKyHDDLyThue" select="$ttkthue/DLyThue/ngayKyHDDLyThue"/><xsl:param name="kyKKhai" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/><xsl:param name="kieuKy" select="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy"/><xsl:param name="tuNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/><xsl:param name="denNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơổ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠỔ'"/><xsl:template name="tkhaiHeader_01_TM">
		<xsl:param name="mauTKhai"/>
		<div class="header_div">
			<div style="text-align:right"><b>Mẫu số: <xsl:value-of select="$mauTKhai"/></b></div><br/>
			<div style="width:100%;padding-top: 6pt;text-align:center">
			<b>CỘNG HÒA XÃ HỘI CHỦ NGHĨA VIỆT NAM<br/>Độc lập-Tự do-Hạnh phúc</b>
			<br/>────────────<br/></div>
			<div style="width:100%;padding-top: 6pt;text-align:center">
			<b>BẢN THUYẾT MINH GIẢI TRÌNH CHÊNH LỆCH DO KHÁC BIỆT<br/>CHUẨN MỰC KẾ TOÁN TÀI CHÍNH</b></div>
			<div style="text-align:center">
				<b>[01]</b> Năm tài chính báo cáo: Năm <xsl:value-of select="$kyKKhai"/> 
				Từ <xsl:value-of select="ihtkk:stringDatetime($ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay,'dd/mm/yyyy')"/> 
				đến <xsl:value-of select="ihtkk:stringDatetime($ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay,'dd/mm/yyyy')"/>
			</div>
			<div style="text-align:center">
				<xsl:if test="$ttkthue/TKhaiThue/loaiTKhai='C'">
					<b>[02]</b> Lần đầu: ☒           <b>[03]</b> Bổ sung lần thứ:
                </xsl:if>
				<xsl:if test="$ttkthue/TKhaiThue/loaiTKhai='B'">
					<b>[02]</b> Lần đầu: ☐           <b>[03]</b> Bổ sung lần thứ: [<xsl:value-of select="$ttkthue/TKhaiThue/soLan"/>]    
                </xsl:if>
			</div>
			<div style="padding-top: 5pt">          <b>[04] Tên đơn vị hợp thành chịu trách nhiệm kê khai: </b> <xsl:value-of select="$ttkthue/NNT/tenNNT"/></div>
			<div style="padding-top: 5pt">          <b>[05]</b> Mã số thuế theo quy định về thuế tối thiểu toàn cầu: <xsl:value-of select="$ttkthue/NNT/mst"/></div>
			<div style="padding-top: 5pt">          <b>[06] Tên đại lý thuế (nếu có): </b> <xsl:value-of select="$ttkthue/DLyThue/tenDLyThue"/></div>
			<div style="padding-top: 5pt">          <b>[07]</b> Mã số thuế: <xsl:value-of select="$ttkthue/DLyThue/mstDLyThue"/></div>
			<div style="padding-top: 5pt">          <b>[08]</b> Hợp đồng đại lý thuế: Số <xsl:value-of select="$ttkthue/DLyThue/soHDongDLyThue"/>           ngày <xsl:value-of select="ihtkk:stringDatetime($ngayKyHDDLyThue,'dd/mm/yyyy')"/></div>
		</div>
	</xsl:template>
 <xsl:template name="tkhaiFooter_01_TM">
		<xsl:variable name="kskthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>
		<br/>
		<div class="footer_div">
			<table>
				<tr>
					<td style="width:30%">
					<b>NHÂN VIÊN ĐẠI LÝ THUẾ</b><br/>
					Họ và tên: <xsl:value-of select="$kskthue/DLyThue/NVienDLy/tenNVienDLyThue"/><br/>
					Chứng chỉ hành nghề số: <xsl:value-of select="$kskthue/DLyThue/NVienDLy/cchiHNghe"/>
					</td>
					<xsl:if test="$kskthue/TKhaiThue/ngayKy">
						<td style="width:30%;text-align:center">
						<i>Ngày <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'dd')"/> 
						tháng <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'mm')"/> 
						năm <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'yyyy')"/></i><br/>
						<b>ĐƠN VỊ HỢP THÀNH CHỊU TRÁCH NHIỆM KÊ KHAI</b><br/>
						<b>hoặc ĐẠI DIỆN HỢP PHÁP CỦA ĐƠN VỊ HỢP THÀNH</b><br/>
						<b>ĐƠN VỊ CHỊU TRÁCH NHIỆM KÊ KHAI</b><br/>
						<i>(Chữ ký, ghi rõ họ tên; chức vụ và đóng dấu (nếu có)/Ký điện tử)</i>
						</td>
					</xsl:if>
					<xsl:if test="not($kskthue/TKhaiThue/ngayKy)">
						<td style="width:30%;text-align:center"/>
					</xsl:if>
				</tr>
				<tr>
					<td style="width:30%"/>
					<td style="width:30%;text-align:center">
					<br/>
					<br/>					
						<xsl:value-of select="$kskthue/TKhaiThue/nguoiKy"/>
					</td>
				</tr>
			</table>
		</div>
	</xsl:template>    
  
	<xsl:template match="/">
		<xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>		
		<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
		<xsl:if test="HSoThueDTu/HSoKhaiThue/PLuc/TKhai_01_TM"/>	
		<xsl:variable name="pl01_tm" select="HSoThueDTu/HSoKhaiThue/PLuc/TKhai_01_TM"/>
		<xsl:call-template name="tkhaiHeader_01_TM">
			<xsl:with-param name="mauTKhai" select="'01/TM'"/>
		</xsl:call-template>
	    
		<div style="padding-top: 6pt">          <b>[09] Đồng tiền sử dụng lập Báo cáo tài chính hợp nhất của công ty mẹ tối cao: </b> <xsl:value-of select="$tkchinh/ten_DonViTien"/></div>
		
		<div style="padding-top: 6pt;text-align:justify">
			<label class="align-l">
				<xsl:if test="$pl01_tm/giam_TruTrachNhiem= 'true'">
				          <b>[10] Áp dụng quy định giảm trừ trách nhiệm: </b>☒</xsl:if>
				<xsl:if test="$pl01_tm/giam_TruTrachNhiem= 'false'">
				          <b>[10] Áp dụng quy định giảm trừ trách nhiệm: </b>☐</xsl:if>
					
				<xsl:if test="$pl01_tm/giam_TruTrachNhiem= '1'">
				          <b>[10] Áp dụng quy định giảm trừ trách nhiệm: </b>☒</xsl:if>
				<xsl:if test="$pl01_tm/giam_TruTrachNhiem= '0'">
				          <b>[10] Áp dụng quy định giảm trừ trách nhiệm: </b>☐</xsl:if>
			</label>
		</div><br/>
		
		<table class="tkhai_table">
			<tr>
				<td class="align-c"><b>TT</b></td>
				<td class="align-c"><b>Mã số thuế đơn vị hợp thành</b></td>
				<td class="align-c"><b>Tên đơn vị hợp thành</b></td>
				<td class="align-c"><b>Chỉ tiêu</b></td>
				<td class="align-c"><b>Mã số chỉ tiêu</b></td>
				<td class="align-c"><b>Số liệu trên Báo cáo tài chính của đơn vị hợp thành</b></td>
				<td class="align-c"><b>Số liệu trên Báo cáo số liệu tài chính phục vụ mục đích hợp nhất của Công ty mẹ tối cao</b></td>
				<td class="align-c"><b>Chênh lệch</b></td>
				<td class="align-c"><b>Nguyên nhân chênh lệch</b></td>
			</tr>
			<tr>
				<td class="align-c">(1)</td>
				<td class="align-c">(2)</td>
				<td class="align-c">(3)</td>
				<td class="align-c">(4)</td>
				<td class="align-c">(5)</td>
				<td class="align-c">(6)</td>
				<td class="align-c">(7)</td>
				<td class="align-c">(8) = (7) - (6)</td>
				<td class="align-c">(9)</td>
			</tr>				
			<xsl:for-each select="$pl01_tm/ChiTiet">
			<xsl:variable name="currentRows1" select="position()"/>																
			<tr>
				<td class="align-c"><xsl:value-of select="$currentRows1"/></td>							
				<td class="align-c"><xsl:value-of select="mst_DVHT"/></td>
				<td class="align-j"><xsl:value-of select="ten_DVHT"/></td>
				<td class="align-j"><xsl:value-of select="ten_ChiTieu"/></td>
				<td class="align-j"><xsl:value-of select="ma_ChiTieu"/></td>
				<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(soLieu_DVHT)"/></td>
				<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(soLieu_CongTyMe)"/></td>
				<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(so_ChenhLech)"/></td>
				<td class="align-j"><xsl:value-of select="nguyen_NhanChenhLech"/></td>
			</tr>														 
			</xsl:for-each>
		</table><br/>
		
		<div>          Tôi cam đoan số liệu, tài liệu khai trên là đúng và chịu trách nhiệm 
		trước pháp luật về những số liệu, tài liệu đã khai.</div>
		
		<xsl:call-template name="tkhaiFooter_01_TM"/>
		<table style="page-break-inside: avoid;">
			<tr>
				<td>
					<div id="sigDiv"/>
				</td>
			</tr>
		</table>
	</xsl:template>		
	
</xsl:stylesheet>