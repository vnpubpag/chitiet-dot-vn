<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="DKyThue/TTinChung"/><xsl:param name="ngayKyHDDLyThue" select="$ttkthue/DLyThue/ngayKyHDDLyThue"/><xsl:param name="kyKKhai" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/><xsl:param name="kieuKy" select="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy"/><xsl:param name="tuNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/><xsl:param name="denNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠ'"/><xsl:template name="tkhaiHeader-pluc">	
        <xsl:param name="mauTKhai"/>
        <xsl:param name="moTaBieuMau"/>
        <xsl:param name="tKhai"/>
        <xsl:param name="tenPL"/>
        <xsl:param name="tenPL1"/>	
        <xsl:param name="ghiChuPL"/>
        
        <div class="header_div">			
            <table class="tb_header">
			
			<!-- mới -->
			<tr>
            <td class="align-c" colspan="3" style="width:80%">
                <b>PHỤ LỤC</b>
            </td>
            <td style="width:17% vertical-align: top;" rowSpan="5" align="top">
                <div class="bieu_mau_div">
                    <div>Mẫu số: <b>
                            <xsl:value-of select="$mauTKhai"/>
                        </b>
                        <br/>(<i>
                            <xsl:value-of select="$moTaBieuMau"/>
                        </i>)
                    </div>
                </div>	
            </td>
			 
        </tr>
		 <tr>
                <td class="bketitle" colspan="3">
					<b>
						<xsl:value-of select="$tenPL"/>
					</b>
                </td>
          </tr>
        <tr>
            <td class="bketitle" colspan="3">
                <b>
                    <xsl:value-of select="$tenPL1"/>
                </b>
            </td>
        </tr>
        <tr>
            <td class="align-c" colspan="3">
                <i>
                    <xsl:value-of select="$ghiChuPL"/>
                </i>
            </td>
        </tr>
			<!-- end -->
                <tr>
                    <td class="align-c" colspan="3">
                        <b>[01]</b> Kỳ tính thuế: <xsl:value-of select="ihtkk:kyTinhThue($kyKKhai,$kieuKy,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay)"/>								
                      
                    </td>
                </tr>
                <tr>
                    <td class="align-l">
                        <b>[02] Tên người nộp thuế: </b> 
                        <xsl:value-of select="$ttkthue/NNT/tenNNT"/>
                    </td><!--style:height="25"-->
                </tr>
                <tr>
                    <td class="align-l">
                        <b>[03]</b> Mã số thuế: <xsl:value-of select="$ttkthue/NNT/mst"/>
                    </td>
                </tr>
                <xsl:if test="$ttkthue/DLyThue">
                    <tr>
                        <td class="align-l">
                            <b>[04] Tên đại lý thuế (nếu có): </b> 
                            <xsl:value-of select="$ttkthue/DLyThue/tenDLyThue"/>
                        </td>
                    </tr>
                    <tr>
                        <td class="align-l">
                            <b>[05]</b> Mã số thuế: <xsl:value-of select="$ttkthue/DLyThue/mstDLyThue"/>
                        </td>
                    </tr>
                </xsl:if>
                <xsl:if test="not($ttkthue/DLyThue)">
                    <tr>
                        <td class="align-l">
                            <b>[04] Tên đại lý thuế (nếu có): </b> 
                        </td>
                    </tr>
                    <tr>
                        <td class="align-l">
                            <b>[05]</b> Mã số thuế: </td>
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
	<xsl:variable name="moTaBieuMau" select="'Ban hành kèm theo Thông tư số 156/2013/TT-BTC  ngày 6/11/2013 của  Bộ Tài chính'"/>
	<xsl:variable name="ghiChuPL" select="''"/>
<!--start phu luc PL03_3B_TNDN-->
		<xsl:if test="HSoThueDTu/HSoKhaiThue/PLuc/PL03_3B_TNDN">	
			<xsl:variable name="pl03-3b_tndn" select="HSoThueDTu/HSoKhaiThue/PLuc/PL03_3B_TNDN"/>
				<xsl:call-template name="tkhaiHeader-pluc">
		<xsl:with-param name="mauTKhai" select="'03-3B/TNDN'"/>
		<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
		<xsl:with-param name="tenPL" select="'THUẾ THU NHẬP DOANH NGHIỆP ĐƯỢC ƯU ĐÃI'"/>
<xsl:with-param name="tenPL1" select="'Đối với cơ sở kinh doanh đầu tư xây dựng dây chuyền sản xuất mới, mở rộng quy mô, đổi mới công nghệ, cải thiện môi trường sinh thái, nâng cao năng lực sản xuất  (dự án đầu tư mở rộng)'"/>
		<xsl:with-param name="ghiChuPL" select="'(Kèm theo tờ khai quyết toán thuế thu nhập doanh nghiệp số 03/TNDN)'"/>
	  </xsl:call-template>				
					<div class="ndungtkhai_div">	
		             <div class="content">	
		             	  <xsl:for-each select="$pl03-3b_tndn/NoiDungPL03_3B">
		             	  		    <table>
							<xsl:variable name="currentRows" select="position()"/>
						    <tr>
						      <td class="align-l"><b><u> A. Xác định điều kiện và mức độ ưu đãi thuế </u></b> </td>
						    </tr>
						    <tr>
					          <td class="align-l"><b><u> 1. Điều kiện ưu đãi. </u></b></td>
							</tr>
							<tr>
                              <td class="align-l">- Ngành nghề, địa bàn đầu tư:</td>
							</tr>						
					        <tr>
             				  <td class="align-l"> <xsl:if test="dieuKienUuDaiNN1 = 'true' "> [x] </xsl:if> <xsl:if test="dieuKienUuDaiNN1 = 'false'">[]</xsl:if>	<xsl:if test="dieuKienUuDaiNN1 = '1'"> [x]</xsl:if> <xsl:if test="dieuKienUuDaiNN1 = '0'">[]</xsl:if> Đầu tư  lắp đặt dây chuyền sản xuất mới không thuộc ngành nghề, lĩnh vực, địa bàn khuyến khích đầu tư. </td>
			                </tr>
					        <tr>
             				  <td class="align-l"> <xsl:if test="dieuKienUuDaiNN2 = 'true' "> [x] </xsl:if>  <xsl:if test="dieuKienUuDaiNN2 = 'false'">[]</xsl:if>	<xsl:if test="dieuKienUuDaiNN2 = '1'"> [x]</xsl:if> <xsl:if test="dieuKienUuDaiNN2 = '0'">[]</xsl:if> Đầu tư vào ngành nghề, lĩnh vực thuộc Danh mục lĩnh vực ưu đãi đầu tư.</td>
			                </tr>
					        <tr>
             				  <td class="align-l"> <xsl:if test="dieuKienUuDaiNN3 = 'true' "> [x] </xsl:if>  <xsl:if test="dieuKienUuDaiNN3 = 'false'">[]</xsl:if>	<xsl:if test="dieuKienUuDaiNN3 = '1'"> [x]</xsl:if> <xsl:if test="dieuKienUuDaiNN3 = '0'">[]</xsl:if> Đầu tư vào ngành nghề, lĩnh vực thuộc Danh mục lĩnh vực đặc biệt ưu đãi đầu tư </td>
			                </tr>
					        <tr>
             				  <td class="align-l"> <xsl:if test="dieuKienUuDaiNN4 = 'true' "> [x] </xsl:if>  <xsl:if test="dieuKienUuDaiNN4 = 'false'">[]</xsl:if>	<xsl:if test="dieuKienUuDaiNN4 = '1'"> [x]</xsl:if> <xsl:if test="dieuKienUuDaiNN4 = '0'">[]</xsl:if> Đầu tư vào địa bàn thuộc Danh mục địa bàn có điều kiện kinh tế - xã hội khó khăn. </td>
			                </tr>
					        <tr>
             				  <td class="align-l"> <xsl:if test="dieuKienUuDaiNN5 = 'true' "> [x] </xsl:if>  <xsl:if test="dieuKienUuDaiNN5 = 'false'">[]</xsl:if>	<xsl:if test="dieuKienUuDaiNN5 = '1'"> [x]</xsl:if> <xsl:if test="dieuKienUuDaiNN5 = '0'">[]</xsl:if> Đầu tư vào địa bàn thuộc Danh mục địa bàn có điều kiện kinh tế - xã hội đặc biệt khó khăn.  </td>
			                </tr><br/>
    						<tr>
                              <td class="align-l">- Dự án đầu tư:</td>
							</tr>	
					        <tr>
             				  <td class="align-l"><xsl:if test="dieuKienUuDaiDA1 = 'true' "> [x] </xsl:if>   <xsl:if test="dieuKienUuDaiDA1 = 'false'">[]</xsl:if>	<xsl:if test="dieuKienUuDaiDA1 = '1'"> [x]</xsl:if> <xsl:if test="dieuKienUuDaiDA1 = '0'">[]</xsl:if> Đầu tư xây dựng dây chuyền sản xuất mới </td>
			                </tr>
					        <tr>
             				  <td class="align-l"><xsl:if test="dieuKienUuDaiDA2 = 'true' "> [x] </xsl:if>   <xsl:if test="dieuKienUuDaiDA2 = 'false'">[]</xsl:if>	<xsl:if test="dieuKienUuDaiDA2 = '1'"> [x]</xsl:if> <xsl:if test="dieuKienUuDaiDA2 = '0'">[]</xsl:if> Đầu tư mở rộng quy mô, đổi mới công nghệ, cải thiện môi trường sinh thái, nâng cao năng lực sản xuất </td>
			                </tr>
            				<tr>
                              <td class="align-l"><b>Trong đó, dự án đầu tư bao gồm các hạng mục đầu tư:</b></td>
							</tr>
					        <tr>
             				  <td class="align-l">- Hạng mục đầu tư: <xsl:value-of select="dieuKienUuDaiDAHM1"/></td>
			                </tr>
					        <tr>
             				  <td class="align-l">- Hạng mục đầu tư: <xsl:value-of select="dieuKienUuDaiDAHM2"/></td>
			                </tr>
					        <tr>
             				  <td class="align-l">- Hạng mục đầu tư: <xsl:value-of select="dieuKienUuDaiDAHM3"/></td>
			                </tr>
					        <tr>
             				  <td class="align-l">- Thời gian đăng ký bắt đầu thực hiện miễn, giảm thuế: <xsl:value-of select="ihtkk:stringDatetime(dieuKienUuDaiDADKMGT, 'dd/mm/yyyy')"/></td>
			                </tr>
			                <tr>
						      <td class="align-l"><b><u>2. Mức độ ưu đãi thuế:</u></b> </td>
						    </tr>
							    <tr>
						      <td class="align-l">2.1- Thuế suất thuế thu nhập doanh nghiệp ưu đãi: <span class="number"><xsl:value-of select="mucDoUuDai"/></span> %</td>
						    </tr>
						    <tr>
						      <td class="align-l">2.2- Thời hạn áp dụng thuế suất ưu đãi <xsl:value-of select="thoiHanUuDai"/> năm, kể từ năm <xsl:value-of select="namBatDauUuDai"/></td>
						    </tr>
						    <tr>
						      <td class="align-l">2.3- Thời gian miễn thuế <xsl:value-of select="thoigianMienThueBD"/> năm, kể từ năm <xsl:value-of select="namMienThueKT"/></td>
						    </tr>
						    <tr>
						      <td class="align-l">2.4- Thời gian giảm 50% số thuế phải nộp: <xsl:value-of select="namPNop50Thue"/> năm, kể từ năm <xsl:value-of select="namKTNop50Thue"/></td>
						    </tr>
   						    <tr>
						      <td class="align-l"><b><u> B. Xác định số thuế thu nhập doanh nghiệp (TNDN) được ưu đãi: </u></b> </td>
						    </tr>	
						    <table>
   						       <tr>
						         <td class="align-r"><i>Đơn vị tiền: Đồng Việt Nam</i></td>
						       </tr><br/>	
							</table>
							<table class="tkhai_table">
						   <tr>
							   <td class="align-c"><b>STT</b></td>
							   <td class="align-c"><b>Chỉ tiêu</b></td>
							   <td class="align-c"><b>Mã chỉ tiêu</b></td>
							   <td class="align-c"><b>Số tiền</b></td>
						   </tr>
						   <tr>
							   <td class="align-c">(1)</td>
							   <td class="align-c">(2)</td>
							   <td class="align-c">(3)</td>
							   <td class="align-c">(4)</td>
						   </tr>
						   <tr>
							   <td class="align-c"><b>3</b></td>
							   <td class="align-l"><b>Xác định thu nhập tính thuế tăng thêm được hưởng ưu đãi </b></td>
							   <td/>
							   <td/>							   
						   </tr>
						   <tr>
							   <td class="align-c">3.1</td>
							   <td class="align-l">Tổng nguyên giá TSCĐ dùng cho sản xuất, kinh doanh trong kỳ tính thuế</td>
							   <td class="align-c">[01]</td>
							   <td class="number align-r"><xsl:value-of select="ct01"/></td>
						   </tr>
						   <tr>
							   <td class="align-c">3.2</td>
							   <td class="align-l">Tổng giá trị TSCĐ đầu tư mới đã đưa vào sản xuất kinh doanh</td>
							   <td class="align-c">[02]</td>
							   <td class="number align-r"><xsl:value-of select="ct02"/></td>
						   </tr>
						   <tr>
							   <td class="align-c">3.3</td>
							   <td class="align-l">Tổng thu nhập tính thuế trong năm</td>
							   <td class="align-c">[03]</td>
							   <td class="number align-r"><xsl:value-of select="ct03"/></td>
						   </tr>
						   <tr>
							   <td class="align-c">3.4</td>
							   <td class="align-l">Thu nhập tăng thêm do đầu tư mang lại được miễn hoặc giảm (đề nghị cho công thức tính)</td>
							   <td class="align-c">[04]</td>
							   <td class="number align-r"><xsl:value-of select="ct04"/></td>
						   </tr>
						   <tr>
							   <td class="align-c"><b>4</b></td>
							   <td class="align-l"><b>Xác định số thuế TNDN chênh lệch do doanh nghiệp hưởng thuế suất ưu đãi </b></td>  
							   <td/>
							   <td/>
						   </tr>
						   <tr>
							   <td class="align-c">4.1</td>
							   <td class="align-l">Thuế TNDN tính theo thuế suất không phải thuế suất ưu đãi</td>
							   <td class="align-c">[05]</td>
							   <td class="number align-r"><xsl:value-of select="ct05"/></td>
						   </tr>
						   <tr>
							   <td class="align-c">4.2</td>
							   <td class="align-l">Thuế TNDN tính theo thuế suất ưu đãi</td>
							   <td class="align-c">[06]</td>
							   <td class="number align-r"><xsl:value-of select="ct06"/></td>
						   </tr>
						   <tr>
							   <td class="align-c">4.3</td>
							   <td class="align-l">Thuế TNDN chênh lệch [07] = [05] – [06]</td>
							   <td class="align-c">[07]</td>
							   <td class="number align-r"><xsl:value-of select="ct07"/></td>
						   </tr>
						   <tr>
							   <td class="align-c"><b>5</b></td>
							   <td class="align-l"><b>Xác định số thuế được miễn, giảm trong kỳ tính thuế</b></td>
							   <td/>
							   <td/>
						   </tr>
						   <tr>
							   <td class="align-c">5.1</td>
							   <td class="align-l">Thuế suất thuế TNDN đang áp dụng (%)</td>
							   <td class="align-c">[08]</td>
							   <td class="number align-r"><xsl:value-of select="ct08"/></td>
						   </tr>
						   <tr>
							   <td class="align-c">5.2</td>
							   <td class="align-l">Thuế thu nhập doanh nghiệp phải nộp</td>
							   <td class="align-c">[09]</td>
							   <td class="number align-r"><xsl:value-of select="ct09"/></td>
						   </tr>
						   <tr>
							   <td class="align-c">5.3</td>
							   <td class="align-l">Tỷ lệ thuế TNDN được miễn hoặc giảm (%)</td>
							   <td class="align-c">[10]</td>
							   <td class="number align-r"><xsl:value-of select="ct10"/></td>
						   </tr>
						   <tr>
							   <td class="align-c">5.4</td>
							   <td class="align-l">Thuế Thu nhập doanh nghiệp được miễn, giảm</td>
							   <td class="align-c">[11]</td>
							   <td class="number align-r"><xsl:value-of select="ct11"/></td>
						   </tr>
					   </table>
				       <br/>
				       </table>	
				       </xsl:for-each>
                  					   
                </div>
			</div>
					<table style="page-break-inside: avoid;width:100%">
<tr>
<td>					
			<xsl:call-template name="tkhaiFooter"/>	
			<div><i><u><b>Ghi chú:</b></u> - TNDN: thu nhập doanh nghiệp.</i></div>
			<div><i> - TSCĐ: tài sản cố định</i></div>
						<div id="sigDiv"/>
</td>
</tr>
</table>			
		</xsl:if>
<!--end phu luc PL03_3B_TNDN-->
	   
	</xsl:template>		
</xsl:stylesheet>