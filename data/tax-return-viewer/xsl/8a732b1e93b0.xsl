<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="DKyThue/TTinChung"/><xsl:param name="ngayKyHDDLyThue" select="$ttkthue/DLyThue/ngayKyHDDLyThue"/><xsl:param name="kyKKhai" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/><xsl:param name="kieuKy" select="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy"/><xsl:param name="tuNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/><xsl:param name="denNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơổ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠỔ'"/><xsl:template name="BieuNguDatNuoc">
		<xsl:param name="mauTKhai_"/>
		<xsl:param name="moTaBieuMau_"/>
		<xsl:param name="ttkthue_"/>
		<xsl:param name="ghuchuTK_"/>
		<tr>
			<td style="width:80%;text-align:center">
				<b>CỘNG HÒA XÃ HỘI CHỦ NGHĨA VIỆT NAM<br/>Độc lập-Tự do-Hạnh phúc</b>
				<br/>-------------------------
            </td>
			<td style="width:17% ; vertical-align: top;" rowSpan="5" align="top">
				<div class="bieu_mau_div">
					<div>Mẫu số: <b>
							<xsl:value-of select="$mauTKhai_"/>
						</b>
						<br/>
						<span class="mtatentkhai" style="font-size:9pt">(
                            <xsl:value-of select="$moTaBieuMau_"/>
                            ) </span>
					</div>
				</div>
			</td>
		</tr>
		<tr>
			<td class="tentkhai">
				<xsl:value-of select="translate($ttkthue_/TKhaiThue/tenTKhai,$smallcase,$uppercase)"/>
			</td>
		</tr>
		<tr>
			<td class="mtatentkhai">
				<div style="width:80% ">
					<xsl:value-of select="$ghuchuTK_"/>
				</div>
			</td>
			<td/>
		</tr>
	</xsl:template><xsl:template name="tkhaiHeader_TemRuou">
		<xsl:param name="mauTKhai"/>
		<xsl:param name="moTaBieuMau"/>
		<xsl:param name="ghuchuTK"/>
		<xsl:param name="ttkthue_" select="$ttkthue"/>
		<xsl:param name="ghuchuTK_" select="$ghuchuTK"/>
		<div class="header_div">

			<table style="width:100%;">
					<xsl:call-template name="BieuNguDatNuoc">
					<xsl:with-param name="mauTKhai_" select="$mauTKhai"/>
					<xsl:with-param name="moTaBieuMau_" select="$moTaBieuMau"/>
					<xsl:with-param name="ttkthue_" select="$ttkthue"/>
					<xsl:with-param name="ghuchuTK_" select="$ghuchuTK"/>
				</xsl:call-template> 
				<br/>
				<br/>
				<tr>
					<td/>
				</tr>
				<tr>
					<td/>
				</tr>
				<tr>
					<td>                  Kính gửi: <xsl:value-of select="$tkchinh/kinhGui"/>
					</td>
				</tr>
				<tr>
					<td>
						<table class="ttinnnt_table">
							<tr>
								<td>
									Tên tổ chức, cá nhân: <xsl:value-of select="$ttkthue/NNT/tenNNT"/>
								</td>
							</tr>
							<tr>
								<td>Mã số thuế: <xsl:value-of select="$ttkthue/NNT/mst"/></td>
							</tr>
							<tr>
								<td>Địa chỉ: <xsl:value-of select="$ttkthue/NNT/dchiNNT"/> 
								</td>
							</tr>
						</table>
					</td>
				</tr>
			</table>
		</div>
			</xsl:template>
 <xsl:template name="tkhaiFooter_TemRuou_03">
	<xsl:variable name="kskthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>
	<div class="footer_div">
		<table>
		    <tr>
		    <td width="10%"/>
		    <td width="40%"/>
			<td class="align-c"><i><xsl:value-of select="$tkchinh/diaDiem"/> Ngày <xsl:value-of select="ihtkk:stringDatetime($tkchinh/ngayBCao,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime($tkchinh/ngayBCao,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime($tkchinh/ngayBCao,'yyyy')"/></i></td>
		    </tr>
			<tr>
				<td width="10%"/>
				<td width="40%" class="align-c"><b/></td>
				<td class="align-c"><b>NGƯỜI ĐẠI DIỆN THEO PHÁP LUẬT</b></td>
			</tr>
			<tr>
			     <td width="10%"/>
				<td width="40%" class="align-c"><br/> <br/></td>
				<td class="align-c"><i>(Ký, đóng dấu và ghi rõ họ, tên)</i></td>
			</tr>
			<tr> 
			<td width="10%"/>
				<td class="align-c" width="50%"/>
				<td class="align-c"><xsl:value-of select="$tkchinh/nguoiDaiDien"/></td>
			</tr>

		</table>
		<br/>
		</div>
	</xsl:template>    
  
	<xsl:template match="/">
	    <xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>		
		<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
		<xsl:variable name="moTaBieuMau" select="'Ban hành kèm theo Thông tư số 160/2013/TT-BTC ngày 14/11/2013 của Bộ Tài chính'"/>
		 <xsl:call-template name="tkhaiHeader_TemRuou">
		<xsl:with-param name="mauTKhai" select="'03'"/>
		<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
		<xsl:with-param name="ghuchuTK" select="''"/>
	  </xsl:call-template>
		  
		<div class="ndungtkhai_div">
            <div class="content">
                      <table class="tkhai_table">
                        <tr>
							<td class="align-c"><b>STT</b></td>
							<td class="align-c"><b>Ký hiệu mẫu</b></td>
							<td class="align-c"><b>Tên tem rượu</b></td>
							<td class="align-c"><b>Ký hiệu</b></td>
							<td class="align-c"><b>Từ số - Đên số</b></td>
							<td class="align-c"><b>Số lượng</b></td>
							<td class="align-c"><b>Ghi chú</b></td>
							
							</tr>
							<tr>
							<td class="align-c"><i>(1)</i></td>
							<td class="align-c"><i>(2)</i></td>
							<td class="align-c"><i>(3)</i></td>
							<td class="align-c"><i>(4)</i></td>
							<td class="align-c"><i>(5)</i></td>
							<td class="align-c"><i>(6)</i></td>
							<td class="align-c"><i>(7)</i></td>
						</tr>
						<div>Ngày <xsl:value-of select="ihtkk:stringDatetime($tkchinh/ngayMatTemRuou,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime($tkchinh/ngayMatTemRuou,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime($tkchinh/ngayMatTemRuou,'yyyy')"/>, <xsl:value-of select="$ttkthue/NNT/tenNNT"/> phát hiện bị mất tem rượu như sau:</div>
				<xsl:for-each select="$tkchinh/BangKe/ChiTietBangKe">
							<xsl:variable name="currentRows" select="position()"/>
							<tr>
								<td class="align-c"><xsl:value-of select="$currentRows"/></td>
								<td class="align-c"><xsl:value-of select="ct2"/></td>
								<td class="align-l"><xsl:value-of select="ct3"/></td>
								<td class="align-l"><xsl:value-of select="ct4"/></td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct5a)"/> - <xsl:value-of select="ihtkk:formatNumber(ct5b)"/></td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct6)"/></td>
								<td class="align-l">
										<xsl:variable name="ct7" select="ct7"/>		
									<xsl:choose>
										<xsl:when test="$ct7 =  '02'">
										  Chưa sử dụng
										</xsl:when>
										<xsl:when test="$ct7 = '03'">
										   Đã dùng nhưng chưa báo cáo sử dụng
										</xsl:when>										
										<xsl:when test="$ct7 = '04'">
										   Đã dùng và đã báo cáo sử dụng
										</xsl:when>
										
									</xsl:choose>
							    </td>
							</tr>
						</xsl:for-each>
									</table> <br/>
						<div>Lý do mất tem rượu: <xsl:value-of select="$tkchinh/lyDoMat"/></div>
                        <div>Nay đơn vị báo cáo với <xsl:value-of select="$tkchinh/tenCQTTiepNhan"/> để phối hợp truy tìm, ngăn chặn lợi dụng và thông báo số tem rượu trên không còn giá trị sử dụng.</div>
		<table style="page-break-inside: avoid;width:100%">
		<tr>
		<td>	  
        <xsl:call-template name="tkhaiFooter_TemRuou_03"/> 
		<div id="sigDiv"/>
		<div><i>(1) Cơ quan quản lý thuế trực tiếp quản lý tổ chức, cá nhân sản xuất rượu</i></div>
		</td>
		</tr>
		</table>	
		</div>	
		</div>
	</xsl:template>		
</xsl:stylesheet>