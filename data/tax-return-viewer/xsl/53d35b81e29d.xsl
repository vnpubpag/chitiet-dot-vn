<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="DKyThue/TTinChung"/><xsl:param name="ngayKyHDDLyThue" select="$ttkthue/DLyThue/ngayKyHDDLyThue"/><xsl:param name="kyKKhai" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/><xsl:param name="kieuKy" select="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy"/><xsl:param name="tuNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/><xsl:param name="denNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơổ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠỔ'"/><xsl:template name="TkhaiHeader_01_MTCN">
		<xsl:param name="mauTKhai"/>
		<xsl:param name="moTaBieuMau"/>
		<xsl:param name="ghuchuTK"/>
		<div class="header_div">
			<table>
				<tr>
					<td style="width:75%;text-align:center"/>
					<td style="width:25% ; vertical-align: top;" align="top">
						<div class="bieu_mau_div">
							<div>Mẫu số <xsl:value-of select="$mauTKhai"/><br/>
								<span class="mtatentkhai" style="font-size:9pt"><xsl:value-of select="$moTaBieuMau"/></span>
							</div>
						</div>
					</td>
				</tr>
			</table><br/>
			<table class="ttinnnt_table">
				<tr>
					<td width="30%">
					<div align="center" style="margin:0; padding:0;">
						<b><xsl:value-of select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue/NNT/tenNNT"/></b>
						 <br/>────────────<br/>
						 Số: <xsl:value-of select="$tkchinh/so"/><br/>
						V/v: Đề nghị miễn tiền chậm nộp
					</div>
				</td>
				<td width="70%">
					<div align="center" style="margin:0; padding:0;">
					<b>CỘNG HÒA XÃ HỘI CHỦ NGHĨA VIỆT NAM<br/>Độc lập-Tự do-Hạnh phúc</b><br/>
					────────────<br/>
					<i><xsl:value-of select="$tkchinh/diaDanh"/>, ngày <xsl:value-of select="ihtkk:stringDatetime($ttkthue/TKhaiThue/ngayKy,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime($ttkthue/TKhaiThue/ngayKy,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime($ttkthue/TKhaiThue/ngayKy,'yyyy')"/></i>
					</div>
				</td>
				</tr>
				<tr>
				<td colspan="2" align="center">
					<br/>
					Kính gửi: <xsl:value-of select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue/TKhaiThue/tenCQTNoiNop"/><br/><br/>
				</td>
				</tr>
				<tr>
					<td colspan="3">
						          Tên người nộp thuế: <xsl:value-of select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue/NNT/tenNNT"/>
					</td>
				</tr>
				<tr>
					<td colspan="3">
						          Mã số thuế: <xsl:value-of select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue/NNT/mst"/>
					</td>
				</tr>
				<tr>
					<td colspan="3">
						          Địa chỉ nhận thông báo: <xsl:value-of select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue/NNT/dchiNNT"/>, <xsl:value-of select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue/NNT/phuongXa"/>, <xsl:value-of select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue/NNT/tenTinhNNT"/>
					</td>
				</tr>
				<tr>
					<td colspan="2">
						          Điện thoại: <xsl:value-of select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue/NNT/dthoaiNNT"/>
						          E-mail: <xsl:value-of select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue/NNT/emailNNT"/>
					</td>
				</tr>
			</table>
		</div>
	</xsl:template>
 <xsl:template name="TkhaiFooter_MTCN">
	<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
	<!-- <xsl:variable name="kskthue" select='HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue' />
	<xsl:variable name="kskthue" select='HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue' /> -->
	<div class="footer_div">
			<table>
			<tr>
					<td width="30%">
					<div align="center" style="margin:0; padding:0;"/>
				</td>
				<td width="70%">
					<div align="center" style="margin:0; padding:0;">
					<b>NGƯỜI NỘP THUẾ hoặc <br/> ĐẠI DIỆN HỢP PHÁP CỦA NGƯỜI NỘP THUẾ</b>
					<br/>
					(Ký, ghi rõ họ tên; chức vụ và đóng dấu (nếu có) hoặc <br/> ký điện tử)
					</div>
				</td>
				</tr>
		</table>
		</div>
	</xsl:template>    
  
	<xsl:template match="/">
	    <xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>		
		<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
		<xsl:variable name="moTaBieuMau" select="'(Ban hành kèm theo Thông tư số 80/2021/TT-BTC ngày 29 tháng 9 năm 2021 của Bộ trưởng Bộ Tài chính)'"/>
		<xsl:call-template name="TkhaiHeader_01_MTCN">
		<xsl:with-param name="mauTKhai" select="'01/MTCN'"/>
		<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
		<xsl:with-param name="ghuchuTK" select="''"/>
	  </xsl:call-template>

		<div class="ndungtkhai_div">
            <div class="content">
                      <!-- <table class="tkhai_table"> -->
                        <tr>
					<td colspan="3">
						          Ngành nghề kinh doanh chính: <xsl:value-of select="$tkchinh/ten_nnkd"/><br/><br/>
					</td>
				</tr>
				<tr>
					<td colspan="3">
						          Đề nghị <xsl:value-of select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue/TKhaiThue/tenCQTNoiNop"/> miễn tiền chậm nộp theo quy định tại Điều 23 Thông tư số 80/2021/TT-BTC ngày 29 tháng 09 năm 2021 của Bộ trưởng Bộ Tài chính, cụ thể như sau:<br/><br/>
					</td>
				</tr>
				<tr>
					<td colspan="3">
						          1. Lý do miễn tiền chậm nộp: <xsl:value-of select="$tkchinh/ten_lydo"/>;<br/><br/>
					</td>
					<td colspan="3">
						          2. Giá trị vật chất bị thiệt hại: <xsl:value-of select="ihtkk:formatNumber($tkchinh/giaTriVatChat)"/> đồng;<br/><br/>
					</td>
					<td colspan="3">
						          3. Số tiền chậm nộp đề nghị miễn: <xsl:value-of select="ihtkk:formatNumber($tkchinh/soTienChamNop)"/> đồng;<br/><br/>
					</td>
				</tr>
				<tr>
					<td colspan="3">          4. Tài liệu gửi kèm: (ghi rõ tên tài liệu, bản chính hay bản sao)<br/></td>
					</tr>
						<xsl:for-each select="$tkchinh/TaiLieuDinhKem/Tailieu">
							<xsl:variable name="currentRows" select="position()"/>
							<tr>
								<td>          (<xsl:value-of select="$currentRows"/>)</td>
								<td><xsl:value-of select="tenTaiLieu"/></td><br/>
	         				</tr>	
	         		</xsl:for-each><br/>
					<td colspan="3">
						          <xsl:value-of select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue/NNT/tenNNT"/> chịu trách nhiệm trước pháp luật về các thông tin nêu trên./.<br/>
					</td>
					<xsl:call-template name="TkhaiFooter_MTCN"/>
				
						<!-- </table>-->
							<table style="page-break-inside: avoid;"> 
			<tr>
				<td>
					<div id="sigDiv"/>
				</td>
			</tr>
		</table>
		</div>	
		</div>
		
					</xsl:template>	

</xsl:stylesheet>