<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="DKyThue/TTinChung"/><xsl:param name="ngayKyHDDLyThue" select="$ttkthue/DLyThue/ngayKyHDDLyThue"/><xsl:param name="kyKKhai" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/><xsl:param name="kieuKy" select="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy"/><xsl:param name="tuNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/><xsl:param name="denNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠ'"/><xsl:template name="BieuNguPhuLuc">
        <xsl:param name="mauTKhai_"/>
        <xsl:param name="moTaBieuMau_"/>
        <xsl:param name="tenPL_"/>
        <xsl:param name="ghiChuPL_"/>
        
        <tr>
            <td class="align-c" colspan="3" style="width:80%">
                <b>PHỤ LỤC</b>
            </td>
            <td style="width:15%" rowSpan="2">
                <div class="bieu_mau_div">
                    <div>Mẫu số: <b>
                            <xsl:value-of select="$mauTKhai_"/>
                        </b>
                        <br/>(<i>
                            <xsl:value-of select="$moTaBieuMau_"/>
                        </i>)
                    </div>
                </div>	
            </td>
			 
        </tr>
        <tr>
            <td class="bketitle" colspan="3">
                <b>
                    <xsl:value-of select="$tenPL_"/>
                </b>
            </td>
        </tr>
        <tr>
            <td class="align-c" colspan="3">
                <i>
                    <xsl:value-of select="$ghiChuPL_"/>
                </i>
            </td>
        </tr>
    </xsl:template><xsl:template name="tkhaiHeader-pluc02_1DK">	
        <xsl:param name="mauTKhai"/>
        <xsl:param name="moTaBieuMau"/>
        <xsl:param name="tKhai"/>
        <xsl:param name="tenPL"/>
        <xsl:param name="ghiChuPL"/>
        
        <div class="header_div">			
            <table class="tb_header">
                <xsl:call-template name="BieuNguPhuLuc">
                    <xsl:with-param name="mauTKhai_" select="$mauTKhai"/>
                    <xsl:with-param name="moTaBieuMau_" select="$moTaBieuMau"/>
                    <xsl:with-param name="tenPL_" select="$tenPL"/>
                    <xsl:with-param name="ghiChuPL_" select="$ghiChuPL"/>
                </xsl:call-template>
                <tr>
                    <td class="align-c">
                              <b>[01]</b> Dầu thô: [<xsl:if test="$tkchinh/LoaiDauKhi/dauTho = 'true' ">x</xsl:if> <xsl:if test="$tkchinh/LoaiDauKhi/dauTho = '1' ">x</xsl:if>] 
                        <b>[02]</b> Condensate: [<xsl:if test="$tkchinh/LoaiDauKhi/condensate = 'true' ">x</xsl:if> <xsl:if test="$tkchinh/LoaiDauKhi/condensate = '1' ">x</xsl:if>]
                        <b>[03]</b> Khí thiên nhiên: [<xsl:if test="$tkchinh/LoaiDauKhi/khiThienNhien = 'true' ">x</xsl:if> <xsl:if test="$tkchinh/LoaiDauKhi/khiThienNhien = '1' ">x</xsl:if>]
                    </td>
                </tr>
                <tr>
                    <td class="align-c" colspan="3"> <b>[04]</b> Kỳ tính thuế: <xsl:value-of select="ihtkk:kyTinhThue($kyKKhai,$kieuKy,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay)"/></td>
                </tr>
                <tr>
                    <td class="align-l">
                        <b>[05] Tên người nộp thuế: </b>  
                        <xsl:value-of select="$ttkthue/NNT/tenNNT"/>
                    </td><!--style:height="25"-->
                </tr>
                <tr>
                    <td class="align-l">[06] Mã số thuế: <xsl:value-of select="$ttkthue/NNT/mst"/></td>
                </tr>
                <xsl:if test="$ttkthue/DLyThue">	 
                    <tr>
                        <td>
                            <b>[07] Tên đơn vị được uỷ quyền [<xsl:if test="$tkchinh/LoaiHinhUyQuyen/donViUyQuyen = 'true' "> X </xsl:if>] hoặc Đại lý thuế [<xsl:if test="$tkchinh/LoaiHinhUyQuyen/daiLyThue = 'true' "> X </xsl:if>]: 
                                <xsl:if test="$tkchinh/LoaiHinhUyQuyen/donViUyQuyen = 'true' "> 
                                    <xsl:value-of select="$tkchinh/tenDonViUyQuyen"/>
                                </xsl:if>
                                <xsl:if test="$tkchinh/LoaiHinhUyQuyen/daiLyThue = 'true' "> 
                                    <xsl:value-of select="$ttkthue/DLyThue/tenDLyThue"/>
                                </xsl:if>
                            </b>
                        </td>
                    </tr>
                    <tr>
                        <td class="align-l">
                            <b>[08]</b> Mã số thuế: <xsl:value-of select="$ttkthue/DLyThue/mstDLyThue"/>
                        </td>
                    </tr>
                </xsl:if>
                <xsl:if test="not($ttkthue/DLyThue)">		 
                    <tr>
                        <td>
                            <b>[07] Tên đơn vị được uỷ quyền [<xsl:if test="$tkchinh/LoaiHinhUyQuyen/donViUyQuyen = 'true' "> X </xsl:if>] hoặc Đại lý thuế [<xsl:if test="$tkchinh/LoaiHinhUyQuyen/daiLyThue = 'true' "> X </xsl:if>]: 
                                <xsl:if test="$tkchinh/LoaiHinhUyQuyen/donViUyQuyen = 'true' "> 
                                    <xsl:value-of select="$tkchinh/tenDonViUyQuyen"/>
                                </xsl:if>
                                <xsl:if test="$tkchinh/LoaiHinhUyQuyen/daiLyThue = 'true' "> </xsl:if>
                            </b>
                        </td>
                    </tr>
                    <tr>
                        <td class="align-l">
                            <b>[08]</b> Mã số thuế: </td>
                    </tr>
                </xsl:if>
            </table>
        </div>
    </xsl:template>
 <xsl:template name="tkhaiFooter">
	<xsl:variable name="kskthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>
	<br/><span>Tôi cam đoan số liệu khai trên là đúng và chịu trách nhiệm trước pháp luật về những số liệu đã khai./... </span>
	<div class="footer_div">
		<table>
			<tr>
				<td width="25%">
					<br/>
					<b>NHÂN VIÊN ĐẠI LÝ THUẾ</b>
				</td>
				<td colspan="1" width="30%"/>
				<td width="35%" class="align-c">
				<br/>
				<i>Ngày <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'yyyy')"/></i>
				</td>
				
			</tr>
			<tr>
				
				<td width="25%">
					Họ và tên: <br/> <br/>
					Chứng chỉ hành nghề số:
				</td>
				<td colspan="1" width="30%">
					<xsl:value-of select="$kskthue/DLyThue/NVienDLy/tenNVienDLyThue"/>
					 <br/> <br/>
					<xsl:value-of select="$kskthue/DLyThue/NVienDLy/cchiHNghe"/>
				</td>
				<xsl:if test="$kskthue/TKhaiThue/ngayKy ">
					<td width="35%" class="align-c">
					<b>NGƯỜI NỘP THUẾ hoặc  <br/> ĐẠI DIỆN HỢP PHÁP CỦA NGƯỜI NỘP THUẾ  </b>
					<br/>
					<i> Ký, ghi rõ họ tên, chức vụ và đóng dấu (nếu có)</i>
					</td>
				</xsl:if>
				<xsl:if test="not($kskthue/TKhaiThue/ngayKy)">
					<td width="35%" style="text-align:center"/>
				</xsl:if>
			</tr>
			<tr>
				
				<td width="25%"/>
				<td colspan="1" width="30%"/>
				<td width="35%" class="align-c"/>
			</tr>
			<tr>
				
				<td width="25%"/>
				<td width="35%"/>
				<td colspan="1" width="30%" class="align-c">
				<br/>
				<br/>					
					<xsl:value-of select="$kskthue/TKhaiThue/nguoiKy"/>
				</td>
			</tr>
		</table>
		<br/>
		</div>
	</xsl:template>    
  
	<xsl:template match="/">
	<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
	<xsl:variable name="moTaBieuMau" select="'Ban hành kèm theo Thông tư số 156/2013/TT-BTC ngày  6/11/2013 của Bộ Tài chính'"/>
	<xsl:variable name="ghiChuPL" select="' '"/>
		
<!--start phu luc 02-1/PL-DK-->

		<xsl:if test="HSoThueDTu/HSoKhaiThue/PLuc/PL_02_1TAIN_DK">	
		<xsl:variable name="pl01" select="HSoThueDTu/HSoKhaiThue/PLuc/PL_02_1TAIN_DK"/>
			<xsl:call-template name="tkhaiHeader-pluc02_1DK">
		<xsl:with-param name="mauTKhai" select="'02-1/PL-DK'"/>
		<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
		<xsl:with-param name="tenPL" select="' SẢN LƯỢNG VÀ DOANH THU XUẤT BÁN DẦU KHÍ'"/>
		<xsl:with-param name="ghiChuPL" select="'(Kèm theo Tờ khai quyết toán thuế tài nguyên đối với dầu khí)'"/>
	  </xsl:call-template>
			<div class="ndungtkhai_div">	
			<div class="content">
						<table class="tkhai_table">
							<tr>
							    <td class="align-c" rowspan="2"><b>STT</b></td>
							    <td class="align-c" rowspan="2"><b>Đơn vị tính sản lượng <br/> (thùng, m3)</b></td>
							    <td class="align-c" colspan="2"><b>Khai thác dầu khí</b></td>
							    <td class="align-c" colspan="4"><b>Xuất bán dầu khí</b></td>
							    <td class="align-c" rowspan="2"><b>Ghi chú</b></td>
							</tr>
							<tr>
							    <td class="align-c"><b>Ngày, tháng, năm</b></td>
							    <td class="align-c"><b>Sản lượng</b></td>
							    <td class="align-c"><b>Ngày, tháng, năm</b></td>
							    <td class="align-c"><b>Sản lượng</b></td>
							    <td class="align-c"><b>Giá tính thuế tài nguyên tạm tính <br/> (USD)</b></td>
							    <td class="align-c"><b>Doanh thu <br/>(USD)</b></td>
							</tr>
							<tr>
								<td class="align-c">(1)</td>
								<td class="align-c">(2)</td>
								<td class="align-c">(3)</td>
								<td class="align-c">(4)</td>
								<td class="align-c">(5)</td>
								<td class="align-c">(6)</td>
								<td class="align-c">(7)</td>
								<td class="align-c">(8)=(6)x(7)</td>
								<td class="align-c">(9)</td>
							</tr>
						   <xsl:for-each select="$pl01/SLuongDThu/CTietSLuongDThu">
									<xsl:variable name="currentRows" select="position()"/>
							<tr>
							  <td class="align-c"><xsl:value-of select="$currentRows"/></td>
							  <td class="align-c"><xsl:value-of select="ct2"/></td>
							  <td class="align-c"><xsl:value-of select="ihtkk:stringDatetime(ct3,'dd/mm/yyyy')"/></td>
							  <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct4)"/></td>
							  <td class="align-c"><xsl:value-of select="ihtkk:stringDatetime(ct5,'dd/mm/yyyy')"/></td>
							  <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct6)"/></td>
							  <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct7)"/></td>
							  <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct8)"/></td>
							  <td class="align-l"><xsl:value-of select="ct9"/></td>
							</tr>
							</xsl:for-each>
							<tr>
							  <td colspan="5" class="align-c"><b>Tổng Cộng</b></td>
							  <td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($pl01/SLuongDThu/tong_ct6)"/></b></td>
							  <td/>
							  <td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($pl01/SLuongDThu/tong_ct8)"/></b></td>
							  <td/>
							</tr>    
                        </table>  
			</div>
			</div>
			<table style="page-break-inside: avoid;" width="100%">
<tr>
<td>
			<xsl:call-template name="tkhaiFooter"/>	
			<div><i><u><b>Ghi chú: </b></u>USD: Đô la Mỹ</i></div>
<div id="sigDiv"/>
</td>
</tr>
</table>				
		</xsl:if>
		
	<!--end phu luc 01/PL-DK-->	
	</xsl:template>		
</xsl:stylesheet>