<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="DKyThue/TTinChung"/><xsl:param name="ngayKyHDDLyThue" select="$ttkthue/DLyThue/ngayKyHDDLyThue"/><xsl:param name="kyKKhai" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/><xsl:param name="kieuKy" select="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy"/><xsl:param name="tuNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/><xsl:param name="denNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơổ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠỔ'"/><xsl:variable name="ttchunghddt" select="TKhai/DLTKhai/TTChung"/><xsl:variable name="ttchunghddt1" select="BCTHSDBLai/DLBCTHSDBLai/TTChung"/><xsl:param name="kyKKhaihddt" select="$ttchunghddt1/KDLieu"/><xsl:param name="kieuKyhddt" select="$ttchunghddt1/LKDLieu"/><xsl:param name="kyKKhaihddttn" select="BCTHSDBLai/DLBCTHSDBLai/TTChung/KTThue"/><xsl:variable name="ttpluc" select="HSoThueDTu/HSoKhaiThue/PLuc"/><xsl:template name="tkhaiHeader_pluc_CNKD_HKD_TCKT">
    <xsl:param name="mauTKhai"/>
    <xsl:param name="moTaBieuMau"/>
    <xsl:param name="ghuchuTK"/>
    <xsl:variable name="pl01" select="HSoThueDTu/HSoKhaiThue/PLuc/PLuc_HKD_CNKD"/>
    <div class="header_div">
        <table>

            <table class="ttinnnt_table">
			
			
                <td style="width:77%;text-align:center">
                    

                    <b>PHỤ LỤC</b>
					<br/>

                    <b>BẢNG KÊ CHI TIẾT HỘ KINH DOANH, CÁ NHÂN KINH DOANH</b>
					<br/>
                    
 (Kèm theo Tờ khai 01/CNKD-TCKT áp dụng đối với tổ chức khai thuế thay, nộp thuế thay cho cá nhân; cá nhân hợp tác kinh doanh với tổ chức)
                </td>
                <td style="width:23% ; vertical-align: top;" rowSpan="5" align="top">
                    <div class="bieu_mau_div">
                        <div>Mẫu số: <b>
                            <xsl:value-of select="$mauTKhai"/>
                        </b>
                            

                            <span class="mtatentkhai" style="font-size:9pt">(
                                <xsl:value-of select="$moTaBieuMau"/>
                                ) </span>
                        </div>
                    </div>
                </td>
               
                <tr>
                    <td colspan="3">
                        <b>[01] Tổ chức khai, nộp thuế thay theo pháp luật quản lý thuế:</b> <xsl:value-of select="$ttkthue/NNT/tenNNT"/>
                    </td>
                </tr>
                <tr>
                    <td colspan="3">
                        <b>[02]</b> Mã số thuế:
                        <xsl:value-of select="$ttkthue/NNT/mst"/>
                    </td>
                </tr>
                


            </table>

        </table>

    </div>
	</xsl:template>
 <xsl:template name="tkhaiFooter_PL_01TCKT_HKD">
	<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
	<xsl:variable name="kskthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>

	<br/><span>Tôi cam đoan những nội dung kê khai trên là đúng và chịu trách nhiệm trước pháp luật về những nội dung đã khai./.</span>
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
				
				<td width="20%">
					Họ và tên: <br/> <br/>
					Chứng chỉ hành nghề số:
				</td>
				<td colspan="1" width="20%">
					<xsl:value-of select="$kskthue/DLyThue/NVienDLy/tenNVienDLyThue"/>
					 <br/> <br/>
					<xsl:value-of select="$kskthue/DLyThue/NVienDLy/cchiHNghe"/>
				</td>
				<xsl:if test="$kskthue/TKhaiThue/ngayKy ">
					<td width="35%" class="align-c">
					<b>NGƯỜI NỘP THUẾ hoặc   ĐẠI DIỆN HỢP PHÁP CỦA NGƯỜI NỘP THUẾ</b>
					<br/>
					<i> (Chữ ký, ghi rõ họ tên; chức vụ và đóng dấu (nếu có)/Ký điện tử)</i>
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
	<xsl:variable name="moTaBieuMau" select="'Kèm theo Thông tư số 18/2026/TT-BTC ngày 05/3/2026 của Bộ trưởng Bộ Tài chính'"/>
	<xsl:variable name="ghiChuPL" select="''"/>
		<xsl:if test="HSoThueDTu/HSoKhaiThue/PLuc/PLuc_HKD_CNKD">	
		<xsl:variable name="pl01" select="HSoThueDTu/HSoKhaiThue/PLuc/PLuc_HKD_CNKD"/>
			<xsl:call-template name="tkhaiHeader_pluc_CNKD_HKD_TCKT">
		<xsl:with-param name="mauTKhai" select="'01/BK-KTHTKD'"/>
		<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
		<xsl:with-param name="tenPL" select="'BẢNG KÊ CHI TIẾT HỘ KINH DOANH, CÁ NHÂN KINH DOANH'"/>
		<xsl:with-param name="ghiChuPL" select="'(Kèm theo Tờ khai 01/TCKT áp dụng đối với tổ chức khai thuế thay, nộp thuế thay cho cá nhân hợp tác kinh doanh với tổ chức)'"/>
	  </xsl:call-template>
	  
	  <div class="ndungtkhai_div">	
			<div class="content">
					<div class="donvitien"><i>Đơn vị tiền: Đồng Việt Nam</i></div>
		
		<table class="tkhai_table">
			<tr>
				<td class="align-c"><b>STT</b></td>
				<td class="align-c"><b>Họ và tên hộ kinh doanh, cá nhân kinh doanh</b></td>
				<td class="align-c"><b>Mã số thuế/Số định danh cá nhân của hộ kinh doanh, cá nhân kinh doanh</b></td>
				<td class="align-c"><b>Doanh thu</b></td>
				<td class="align-c"><b>Số thuế TNCN phải nộp</b></td>
				<td class="align-c"><b>HKD, CNKD thuộc diện giảm thuế TNCN theo NQ43/2026/QH16</b></td>
				
			</tr>
			<tr>
				<td class="align-c">[03]</td>
				<td class="align-c">[04]</td>
				<td class="align-c">[05]</td>
				<td class="align-c">[06]</td>
				<td class="align-c">[07]</td>
				<td class="align-c">[07a]</td>
				
			</tr>
			
				<xsl:for-each select="$pl01/CTietBKeHKD_CNKD">
					<xsl:variable name="currentRows" select="position()"/>
						<tr>
							  <td class="align-c"><xsl:value-of select="$currentRows"/></td>
							  <td><xsl:value-of select="ct04"/></td>
							  <td class="align-c"><xsl:value-of select="ct05"/></td>
							  <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct06)"/></td>
							  <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct07)"/></td>
							  <td class="align-c"><xsl:if test="ct7a='true' or ct7a='1'">[x]</xsl:if></td>
						</tr>
				</xsl:for-each>
							
							<tr>
							    <td/>
								<td colspan="2" class="align-c"><b>Tổng cộng</b></td>
								<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($pl01/ct08)"/></b></td>
								<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($pl01/ct09)"/></b></td>
								<td/>
							</tr>
		
						
						
		</table>
</div>
</div>
<xsl:call-template name="tkhaiFooter_PL_01TCKT_HKD">
	</xsl:call-template>
	</xsl:if><table style="page-break-inside: avoid;">
			<tr>
				<td>
					<div id="sigDiv"/>
				</td>
			</tr>
		</table>
		</xsl:template>		
</xsl:stylesheet>