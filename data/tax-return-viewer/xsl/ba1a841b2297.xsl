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
	</xsl:template><xsl:template name="tkhaiHeader_06TemRuou">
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
					<td class="align-c">
						<b/> Kỳ tính thuế: <xsl:value-of select="ihtkk:kyTinhThue($kyKKhai,$kieuKy,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay)"/>
					</td>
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
 <xsl:template name="tkhaiFooter_TemRuou">
	<xsl:variable name="kskthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>
	<div class="footer_div">
	<br/>

	<br/>
		<table>
		<tr>
			<td width="10%"/>
				<td width="40%" class="align-c"><b/></td>
				<td class="align-c"><i><xsl:value-of select="$tkchinh/diaDiem"/>Ngày <xsl:value-of select="ihtkk:stringDatetime($tkchinh/ngayBCao,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime($tkchinh/ngayBCao,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime($tkchinh/ngayBCao,'yyyy')"/></i></td>
		</tr>
			<tr>
			    <td width="10%"/>
				<td width="40%" class="align-c"><b>Người lập biểu </b></td>
				<td class="align-c"><b>NGƯỜI ĐẠI DIỆN THEO PHÁP LUẬT</b></td>
			</tr>
			<tr>
		      	<td width="10%"/>
				<td width="40%" class="align-c"><i>(Ký, ghi rõ họ tên): </i><br/> <br/></td>
				<td class="align-c"><i>(Ký, đóng dấu và ghi rõ họ, tên)</i></td>
			</tr>
			<tr> <td width="10%"/>
				<td class="align-c" width="40%"><xsl:value-of select="$tkchinh/nguoiLapBieu"/></td>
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
		 <xsl:call-template name="tkhaiHeader_06TemRuou">
		<xsl:with-param name="mauTKhai" select="'06'"/>
		<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
		<xsl:with-param name="ghuchuTK" select="''"/>
	  </xsl:call-template>
		  
		<div class="ndungtkhai_div">
            <div class="content">
                      <table class="tkhai_table">
                         <tr>
							 <td rowspan="4" class="align-c"><b>STT</b></td>
							 <td rowspan="4" class="align-c"><b>Ký hiệu mẫu</b></td>
							 <td rowspan="4" class="align-c"><b>Tên tem</b></td>
							 <td rowspan="4" class="align-c"><b>Ký hiệu</b></td>
							 <td colspan="5" class="align-c"><b>Số tồn đầu kỳ, mua trong kỳ </b></td>
							 <td colspan="8" class="align-c"><b>Số sử dụng, mất, huỷ trong kỳ</b></td>
							 <td colspan="3" rowspan="3" class="align-c"><b>Tồn cuối kỳ</b></td>
						</tr>
						<tr>
							<td rowspan="3" class="align-c"><b>Tổng số</b></td>
							<td colspan="2" rowspan="2" class="align-c"><b>Số tồn đầu kỳ</b></td>
							<td colspan="2" rowspan="2" class="align-c"><b>Số mua trong kỳ</b></td>
							<td colspan="3" rowspan="2" class="align-c"><b>Tổng số sử dụng, mất, huỷ</b></td>
							<td colspan="5" class="align-c"><b>Trong đó</b></td>
						</tr>
						<tr>
						<td rowspan="2" class="align-c"><b>Số lượng đã sử dụng</b></td>
							<td colspan="2" class="align-c"><b>Mất</b></td>
							<td colspan="2" class="align-c"><b>Hủy</b></td>
						</tr>
						<tr>
							<td class="align-c"><b>Từ số</b></td>
							<td class="align-c"><b>Đến số</b></td>
							<td class="align-c"><b>Từ số</b></td>
							<td class="align-c"><b>Đến số</b></td>
							<td class="align-c"><b>Từ số</b></td>
							<td class="align-c"><b>Đến số</b></td>
							<td class="align-c"><b>Cộng</b></td>
							<td class="align-c"><b>Số lượng</b></td>
							<td class="align-c"><b>Số</b></td>
							<td class="align-c"><b>Số lượng</b></td>
							<td class="align-c"><b>Số</b></td>
							<td class="align-c"><b>Từ số</b></td>
							<td class="align-c"><b>Đến số</b></td>
							<td class="align-c"><b>Số lượng</b></td>
						</tr>
					    <tr>
							<td class="align-c"><i>(1)</i></td>
							<td class="align-c"><i>(2)</i></td>
							<td class="align-c"><i>(3)</i></td>
							<td class="align-c"><i>(4)</i></td>
							<td class="align-c"><i>(5)</i></td>
							<td class="align-c"><i>(6)</i></td>
							<td class="align-c"><i>(7)</i></td>
							<td class="align-c"><i>(8)</i></td>
							<td class="align-c"><i>(9)</i></td>
							<td class="align-c"><i>(10)</i></td>
							<td class="align-c"><i>(11)</i></td>
							<td class="align-c"><i>(12)</i></td>
							<td class="align-c"><i>(13)</i></td>
							<td class="align-c"><i>(14)</i></td>
							<td class="align-c"><i>(15)</i></td>
							<td class="align-c"><i>(16)</i></td>
							<td class="align-c"><i>(17)</i></td>
							<td class="align-c"><i>(18)</i></td>
							<td class="align-c"><i>(19)</i></td>
							<td class="align-c"><i>(20)</i></td>
						</tr>
				<xsl:for-each select="$tkchinh/BangKe/ChiTietBangKe">
							<xsl:variable name="currentRows" select="position()"/>
							<tr>
								<td class="align-c"><xsl:value-of select="$currentRows"/></td>
								<td class="align-c"><xsl:value-of select="ct2"/></td>
								<td class="align-l"><xsl:value-of select="ct3"/></td>
								<td class="align-l"><xsl:value-of select="ct4"/></td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct5)"/></td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct6)"/></td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct7)"/></td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct8)"/></td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct9)"/></td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct10)"/></td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct11)"/></td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct12)"/></td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct13)"/></td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct14)"/></td>
								<td class="align-r"><xsl:value-of select="ct15"/></td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct16)"/></td>
								<td class="align-r"><xsl:value-of select="ct17"/></td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct18)"/></td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct19)"/></td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct20)"/></td>

							</tr>
						</xsl:for-each>
									</table> <br/>
						<div>Cam kết báo cáo tình hình sử dụng hóa đơn trên đây là đúng sự thật, nếu sai, đơn vị chịu hoàn toàn trách nhiệm trước pháp luật. <xsl:value-of select="$tkchinh/lyDoMat"/></div>
                        
		<table style="page-break-inside: avoid;width:100%">
		<tr>
		<td>	  
        <xsl:call-template name="tkhaiFooter_TemRuou"/> 
		<div id="sigDiv"/>
		<div><i>(1) Cơ quan quản lý thuế trực tiếp quản lý tổ chức, cá nhân sản xuất rượu</i></div>
		</td>
		</tr>
		</table>	
		</div>	
		</div>
	</xsl:template>		
</xsl:stylesheet>