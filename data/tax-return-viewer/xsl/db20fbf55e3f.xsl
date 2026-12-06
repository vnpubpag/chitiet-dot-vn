<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="DKyThue/TTinChung"/><xsl:param name="ngayKyHDDLyThue" select="$ttkthue/DLyThue/ngayKyHDDLyThue"/><xsl:param name="kyKKhai" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/><xsl:param name="kieuKy" select="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy"/><xsl:param name="tuNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/><xsl:param name="denNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠ'"/><xsl:template name="BieuNguDatNuoc">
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
            </td><td/>					
        </tr>
    </xsl:template><xsl:template name="tkhaiHeader-DK3">
        <xsl:param name="mauTKhai"/>
        <xsl:param name="moTaBieuMau"/>
        <xsl:param name="ghuchuTK"/>
        
	
        <div class="header_div">			
            <table class="tb_header">						
                 <xsl:call-template name="BieuNguDatNuoc">
                    <xsl:with-param name="mauTKhai_" select="$mauTKhai"/>
                    <xsl:with-param name="moTaBieuMau_" select="$moTaBieuMau"/>
                    <xsl:with-param name="ttkthue_" select="$ttkthue"/>
                    <xsl:with-param name="ghuchuTK_" select="$ghuchuTK"/>
                </xsl:call-template>
                <tr>
                    <td class="align-c">
                            <b>[01]</b> Dầu thô: [<xsl:if test="$tkchinh/LoaiDauKhi/dauTho = 'true' ">x</xsl:if> <xsl:if test="$tkchinh/LoaiDauKhi/dauTho = '1' ">x</xsl:if>] 
                        <b>[02]</b> Condensate: [<xsl:if test="$tkchinh/LoaiDauKhi/condensate = 'true' ">x</xsl:if> <xsl:if test="$tkchinh/LoaiDauKhi/condensate = '1' ">x</xsl:if>]
                        <b>[03]</b> Khí thiên nhiên: [<xsl:if test="$tkchinh/LoaiDauKhi/khiThienNhien = 'true' ">x</xsl:if> <xsl:if test="$tkchinh/LoaiDauKhi/khiThienNhien = '1' ">x</xsl:if>]
                    </td>
                </tr>
                <tr>
                    <td class="align-c">
                        <b>[04]</b> Kỳ tính thuế: <xsl:value-of select="ihtkk:kyTinhThue($kyKKhai,$kieuKy,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay)"/>								
                      
                    </td>
                </tr>
                <tr>
                    <td class="align-c">	
                        <xsl:if test="$ttkthue/TKhaiThue/loaiTKhai='C'">						
                            <b>[05]</b> Lần đầu: [X] <b>[06] </b>Bổ sung lần thứ: [ ]    
                        </xsl:if>
                        <xsl:if test="$ttkthue/TKhaiThue/loaiTKhai='B'">						
                            <b>[05]</b> Lần đầu: [ ] <b>[06] </b>Bổ sung lần thứ: [<xsl:value-of select="$ttkthue/TKhaiThue/soLan"/>]    
                        </xsl:if>
                    </td>
                </tr>
                <tr>
                    <td>
                        <br/>
                        <table class="ttinnnt_table">
                            <tr>
                                <td colspan="3">
                                    <b>[07] Tên người nộp thuế</b>: <xsl:value-of select="$ttkthue/NNT/tenNNT"/>
                                </td>
                            </tr>
                            <tr>
                                <td colspan="3">
                                    <b>[08] Mã số thuế: </b>
                                    <xsl:value-of select="$ttkthue/NNT/mst"/>
                                </td>
                            </tr>
                            <tr>
                                <td>
                                    <b>[09] </b> Địa chỉ: <xsl:value-of select="$ttkthue/NNT/dchiNNT"/>
                                </td>
                            </tr>
                            <tr>
                                <td>
                                    <b>[10]</b> Quận/Huyện: <xsl:value-of select="$ttkthue/NNT/tenHuyenNNT"/>
                                </td>
                                <td colspan="2">
                                    <b>[11]</b> Tỉnh/Thành phố: <xsl:value-of select="$ttkthue/NNT/tenTinhNNT"/>
                                </td>
                            </tr>
                            <tr>
                                <td>
                                    <b>[12] </b> Điện thoại: <xsl:value-of select="$ttkthue/NNT/dthoaiNNT"/>
                                </td>
                                <td>
                                    <b>[13] </b>Fax: <xsl:value-of select="$ttkthue/NNT/faxNNT"/>
                                </td>
                                <td>
                                    <b>[14]</b> E-mail: <xsl:value-of select="$ttkthue/NNT/emailNNT"/>
                                </td>
                            </tr>
                            <tr>
                                <td colspan="3">
                                    <b>[15]</b> Hợp đồng dầu khí lô: <xsl:value-of select="$tkchinh/ct15"/>
                                </td>
                            </tr>
                            <xsl:if test="$ttkthue/DLyThue">	
                                <tr>
                                    <td colspan="3">
                                        <br/>
                                        <b>[16] Tên đơn vị được uỷ quyền [<xsl:if test="$tkchinh/CT16/donViUyQuyen = 'true' "> X </xsl:if>] hoặc Đại lý thuế [<xsl:if test="$tkchinh/CT16/daiLyThue = 'true' "> X </xsl:if>]:
                                            <xsl:if test="$tkchinh/CT16/donViUyQuyen = 'true' "> 
                                                <xsl:value-of select="$tkchinh/tenDonViUyQuyen"/> 
                                            </xsl:if> 
                                            <xsl:if test="$tkchinh/CT16/daiLyThue = 'true' "> 
                                                <xsl:value-of select="$ttkthue/DLyThue/tenDLyThue"/> 
                                            </xsl:if>
                                        </b>
                                    </td>
                                </tr>
                                <tr>
                                    <td colspan="3">
                                        <b>[17] Mã số thuế: </b>
                                        <xsl:value-of select="$ttkthue/DLyThue/mstDLyThue"/>
                                    </td>
                                </tr>
                                <tr colspan="3">
                                    <td>
                                        <b>[18]</b> Địa chỉ: <xsl:value-of select="$ttkthue/DLyThue/dchiDLyThue"/>
                                    </td>
                                </tr>
                                <tr>
                                    <td>
                                        <b>[19]</b> Quận/Huyện: <xsl:value-of select="$ttkthue/DLyThue/tenHuyenDLyThue"/>
                                    </td>
                                    <td colspan="2">
                                        <b>[20] </b>Tỉnh/Thành phố: <xsl:value-of select="$ttkthue/DLyThue/tenTinhDLyThue"/>
                                    </td>
                                </tr>
                                <tr>
                                    <td>
                                        <b>[21]</b> Điện thoại: <xsl:value-of select="$ttkthue/DLyThue/dthoaiDLyThue"/>
                                    </td>
                                    <td>
                                        <b>[22]</b> Fax: <xsl:value-of select="$ttkthue/DLyThue/faxDLyThue"/>
                                    </td>
                                    <td>
                                        <b>[23]</b> E-mail: <xsl:value-of select="$ttkthue/DLyThue/emailDLyThue"/>
                                    </td>
                                </tr>
                                <tr>
                                    <td>
                                        <b>[24] </b> Hợp đồng uỷ quyền hoặc Hợp đồng đại lý thuế, số: <xsl:value-of select="$ttkthue/DLyThue/soHDongDLyThue"/>
                                    </td>
                                    <td colspan="2"> ngày <xsl:value-of select="ihtkk:stringDatetime($ngayKyHDDLyThue,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime($ngayKyHDDLyThue,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime($ngayKyHDDLyThue,'yyyy')"/>
                                    </td>
                                </tr>
                            </xsl:if>
                            <xsl:if test="not($ttkthue/DLyThue)">
                                <tr>
                                    <td colspan="3">
                                        <br/>
                                        <b>[16] Tên đơn vị được uỷ quyền [<xsl:if test="$tkchinh/CT16/donViUyQuyen = 'true' "> X </xsl:if>] hoặc Đại lý thuế [<xsl:if test="$tkchinh/CT16/daiLyThue = 'true' "> X </xsl:if>]:
                                            <xsl:if test="$tkchinh/CT16/donViUyQuyen = 'true' "> 
                                                <xsl:value-of select="$tkchinh/tenDonViUyQuyen"/> 
                                            </xsl:if> 
                                            <xsl:if test="$tkchinh/CT16/daiLyThue = 'true' "> </xsl:if>
                                        </b>
                                    </td>
                                </tr>
                                <tr>
                                    <td colspan="3">
                                        <b>[17] Mã số thuế: </b>
                                    </td>
                                </tr>
                                <tr colspan="3">
                                    <td>
                                        <b>[18]</b> Địa chỉ: 
                                    </td>
                                </tr>
                                <tr>
                                    <td>
                                        <b>[19]</b> Quận/Huyện: 
                                    </td>
                                    <td colspan="2">
                                        <b>[20] </b>Tỉnh/Thành phố:
                                    </td>
                                </tr>
                                <tr>
                                    <td>
                                        <b>[21]</b> Điện thoại: 
                                    </td>
                                    <td>
                                        <b>[22]</b> Fax: 
                                    </td>
                                    <td>
                                        <b>[23]</b> E-mail: 
                                    </td>
                                </tr>
                                <tr>
                                    <td>
                                        <b>[24] </b> Hợp đồng uỷ quyền hoặc Hợp đồng đại lý thuế, số: 
                                    </td>
                                    <td colspan="2"> ngày  tháng  năm 
                                    </td>
                                </tr>
                            </xsl:if>
                        </table>
                    </td>
                </tr>
						
            </table>
        </div>
			
        <div class="giahan_div">	
            <xsl:if test="$ttkthue/TKhaiThue/giaHan">				
                <xsl:if test="$ttkthue/TKhaiThue/giaHan = 'true' ">
                    <table class="tb_header">
                        <tr>
                            <td>[X]Gia hạn
                            </td>
                        </tr>
                        <tr>
                            <td>Trường hợp được gia hạn: <xsl:value-of select="$tkchinh/lyDoGiaHan"/>
                            </td>
                        </tr>
                    </table>
                </xsl:if>
                <xsl:if test="$ttkthue/TKhaiThue/giaHan = '' ">
                    <table class="tb_header">
                        <tr>
                            <td>[]Gia hạn
                            </td>
                        </tr>							
                    </table>
                </xsl:if>
            </xsl:if>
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
	<xsl:variable name="ghiChuPL" select="' '"/>
		 <xsl:call-template name="tkhaiHeader-DK3">
		<xsl:with-param name="mauTKhai" select="'02/TAIN-DK'"/>
		<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
		<xsl:with-param name="ghuchuTK" select="''"/>
	 </xsl:call-template>
		<div class="ndungtkhai_div">
		<div class="content">
		 <table class="tkhai_table">
             <tr>
				<td class="align-c"><b>STT</b></td>
				<td class="align-c"><b>Chỉ tiêu</b></td>
				<td class="align-c"><b>Mã chỉ tiêu</b></td>
				<td class="align-c"><b>Đơn vị tính</b></td>
				<td class="align-c"><b>Giá trị</b></td>
			 </tr>
			  <tr>
				<td class="align-c"><b>(1)</b></td>
				<td class="align-c"><b>(2)</b></td>
				<td class="align-c"><b>(3)</b></td>
				<td class="align-c"><b>(4)</b></td>
				<td class="align-c"><b>(5)</b></td>
			 </tr>
			 <tr>
				<td class="align-c"><b>I</b></td>
				<td class="align-l"><b>Số ngày khai thác dầu khí trong kỳ tính thuế</b></td>
				<td class="align-c"><b>[25]</b></td>
				<td class="align-c"><b>Ngày</b></td>
				<td class="number align-r"><b><xsl:value-of select="$tkchinh/ct25"/></b></td>
			 </tr>
			 <tr>
				<td class="align-c"><b>II</b></td>
				<td class="align-l"><b>Sản lượng</b></td>
				<td class="align-c"/>
				<td class="align-c"/>
				<td class="align-r"/>
			 </tr>
			 <tr>
				<td class="align-c">1</td>
				<td class="align-l">Sản lượng dầu khí chịu thuế tài nguyên kỳ tính thuế trước chuyển sang</td>
				<td class="align-c">[26]</td>
				<td class="align-c">Thùng; m3</td>
				<td class="number align-r"><xsl:value-of select="$tkchinh/ct26"/></td>
			 </tr>
			 <tr>
				<td class="align-c">2</td>
				<td class="align-l">Sản lượng dầu khí chịu thuế tài nguyên trong kỳ tính thuế</td>
				<td class="align-c">[27]</td>
				<td class="align-c">Thùng; m3</td>
				<td class="number align-r"><xsl:value-of select="$tkchinh/ct27"/></td>
			 </tr>
			 <tr>
				<td class="align-c">3</td>
				<td class="align-l">Sản lượng dầu khí chịu thuế tài nguyên thực tế  bán trong kỳ tính thuế [28]=[28a]+[28b]</td>
				<td class="align-c">[28]</td>
				<td class="align-c">Thùng; m3</td>
				<td class="number align-r"><xsl:value-of select="$tkchinh/ct28"/></td>
			 </tr>
			 <tr>
				<td class="align-c">3.1</td>
				<td class="align-l"> - Xuất khẩu</td>
				<td class="align-c">[28a]</td>
				<td class="align-c">Thùng; m3</td>
				<td class="number align-r"><xsl:value-of select="$tkchinh/ct28a"/></td>
			 </tr>
			 <tr>
				<td class="align-c">3.2</td>
				<td class="align-l"> - Tiêu thụ nội địa</td>
				<td class="align-c">[28b]</td>
				<td class="align-c">Thùng; m3</td>
				<td class="number align-r"><xsl:value-of select="$tkchinh/ct28b"/></td>
			 </tr>
			 <tr>
				<td class="align-c">4</td>
				<td class="align-l">Sản lượng dầu khí chịu thuế tài nguyên chuyển sang kỳ tính thuế sau [29]=[26]+[27]-[28]</td>
				<td class="align-c">[29]</td>
				<td class="align-c">Thùng; m3</td>
				<td class="number align-r"><xsl:value-of select="$tkchinh/ct29"/></td>
			 </tr>
			 <tr>
				<td class="align-c">5</td>
				<td class="align-l">Sản lượng dầu khí chịu thuế tài nguyên bình quân/ngày trong kỳ tính thuế [30]=[27]/[25]</td>
				<td class="align-c">[30]</td>
				<td class="align-c">Thùng; m3</td>
				<td class="number align-r"><xsl:value-of select="$tkchinh/ct30"/></td>
			 </tr>
			 <tr>
				<td class="align-c"><b>III</b></td>
				<td class="align-l"><b>Tổng doanh thu xuất bán trong kỳ tính thuế</b></td>
				<td class="align-c"><b>[31]</b></td>
				<td class="align-c"><b>USD</b></td>
				<td class="number align-r"><b><xsl:value-of select="$tkchinh/ct31"/></b></td>
			 </tr>
			 <tr>
				<td class="align-c"><b>IV</b></td>
				<td class="align-l"><b>Tỷ lệ thuế tài nguyên bằng dầu khí trong kỳ tính thuế</b></td>
				<td class="align-c"><b>[32]</b></td>
				<td class="align-c"><b>%</b></td>
				<td class="number align-r"><b><xsl:value-of select="$tkchinh/ct32"/></b></td>
			 </tr>
			 <tr>
				<td class="align-c"><b>V</b></td>
				<td class="align-l"><b>Thuế tài nguyên tính bằng dầu khí</b></td>
				<td class="align-c"><b/></td>
				<td class="align-c"><b/></td>
				<td class="number align-r"><b/></td>
			 </tr>
			 <tr>
				<td class="align-c">1</td>
				<td class="align-l">Thuế tài nguyên bằng dầu khí chưa bán kỳ tính thuế trước chuyển sang</td>
				<td class="align-c">[33]</td>
				<td class="align-c">Thùng; m3</td>
				<td class="number align-r"><xsl:value-of select="$tkchinh/ct33"/></td>
			 </tr>
			 <tr>
				<td class="align-c">2</td>
				<td class="align-l">Thuế tài nguyên bằng dầu khí phải nộp trong kỳ tính thuế [34]=[27]x[32]</td>
				<td class="align-c">[34]</td>
				<td class="align-c">Thùng; m3</td>
				<td class="number align-r"><xsl:value-of select="$tkchinh/ct34"/></td>
			 </tr>
			 <tr>
				<td class="align-c">3</td>
				<td class="align-l">Thuế tài nguyên bằng dầu khí bán trong kỳ tính thuế [35]=[28]x[32]</td>
				<td class="align-c">[35]</td>
				<td class="align-c">Thùng; m3</td>
				<td class="number align-r"><xsl:value-of select="$tkchinh/ct35"/></td>
			 </tr>
			 <tr>
				<td class="align-c">4</td>
				<td class="align-l">Thuế tài nguyên bằng dầu khí chưa bán chuyển kỳ tính thuế sau [36]=[33]+[34]-[35]</td>
				<td class="align-c">[36]</td>
				<td class="align-c">Thùng; m3</td>
				<td class="number align-r"><xsl:value-of select="$tkchinh/ct36"/></td>
			 </tr>
			 <tr>
				<td class="align-c"><b>VI</b></td>
				<td class="align-l"><b>Giá tính thuế tài nguyên trong kỳ tính thuế [37]=[31]/[28]</b></td>
				<td class="align-c"><b>[37]</b></td>
				<td class="align-c"><b>USD/thùng; USD/m3</b></td>
				<td class="number align-r"><b><xsl:value-of select="$tkchinh/ct37"/></b></td>
			 </tr>
			 <tr>
				<td class="align-c"><b>VII</b></td>
				<td class="align-l"><b>Số tiền thuế tài nguyên phải nộp trong kỳ tính thuế [38]=[39]+[40]</b></td>
				<td class="align-c"><b>[38]</b></td>
				<td class="align-c"><b>USD</b></td>
				<td class="number align-r"><b><xsl:value-of select="$tkchinh/ct38"/></b></td>
			 </tr>
			 <tr>
				<td class="align-c">1</td>
				<td class="align-l">Số tiền thuế tài nguyên kỳ trước chuyển sang [39]=[33]x[37]</td>
				<td class="align-c">[39]</td>
				<td class="align-c">USD</td>
				<td class="number align-r"><xsl:value-of select="$tkchinh/ct39"/></td>
			 </tr>
			 <tr>
				<td class="align-c">2</td>
				<td class="align-l">Số tiền thuế tài nguyên phát sinh trong kỳ tính thuế  [40]=([28]-[26])x[32]x[37]</td>
				<td class="align-c">[40]</td>
				<td class="align-c">USD</td>
				<td class="number align-r"><xsl:value-of select="$tkchinh/ct40"/></td>
			 </tr>
			 <tr>
				<td class="align-c"><b>VIII</b></td>
				<td class="align-l"><b>Số tiền thuế tài nguyên tạm tính đã kê khai trong kỳ tính thuế</b></td>
				<td class="align-c"><b>[41]</b></td>
				<td class="align-c"><b>USD</b></td>
				<td class="number align-r"><b><xsl:value-of select="$tkchinh/ct41"/></b></td>
			 </tr>
			 <tr>
				<td class="align-c"><b>IX</b></td>
				<td class="align-l"><b>Chênh lệch giữa số tiền phải nộp theo quyết toán với số đã kê khai trong kỳ tính thuế [42]=[38]-[41] </b></td>
				<td class="align-c"><b>[42]</b></td>
				<td class="align-c"><b>USD</b></td>
				<td class="number align-r"><b><xsl:value-of select="$tkchinh/ct42"/></b></td>
			 </tr>
	    </table>	
	   </div>
       </div>
<table style="page-break-inside: avoid;" width="100%">
<tr>
<td>	   
	 <xsl:call-template name="tkhaiFooter"/>
	 <div class="ghichu">
	 <div><i><b><u>Ghi chú:</u></b></i></div><br/>
	 <div><i>- Trường hợp một NNT khai thác đồng thời dầu thô, condensate và khí thiên nhiên thì kê khai thành từng tờ khai riêng biệt.</i></div><br/>
	 <div><i>- USD: Đô la Mỹ</i></div><br/>
	 </div>
<div id="sigDiv"/>
</td>
</tr>
</table>		 
	</xsl:template>		
</xsl:stylesheet>